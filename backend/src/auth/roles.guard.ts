import { Injectable, CanActivate, ExecutionContext, ForbiddenException } from '@nestjs/common';
import { Reflector } from '@nestjs/core';
import { UserRole } from '../schemas/user.schema';

export const ROLES_KEY = 'roles';

export const Roles = (...roles: UserRole[]) => {
    return (target: any, key?: string, descriptor?: any) => {
        Reflect.defineMetadata(ROLES_KEY, roles, descriptor ? descriptor.value : target);
        return descriptor || target;
    };
};

@Injectable()
export class RolesGuard implements CanActivate {
    constructor(private reflector: Reflector) { }

    canActivate(context: ExecutionContext): boolean {
        const requiredRoles = this.reflector.get<UserRole[]>(ROLES_KEY, context.getHandler());
        if (!requiredRoles) {
            return true;
        }
        const { user } = context.switchToHttp().getRequest();
        if (!requiredRoles.includes(user.role)) {
            throw new ForbiddenException('You do not have permission to access this resource');
        }
        return true;
    }
}
