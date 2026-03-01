import { Controller, Get, Delete, Patch, Param, Body, UseGuards, ValidationPipe } from '@nestjs/common';
import { IsEnum } from 'class-validator';
import { AuthGuard } from '@nestjs/passport';
import { RolesGuard, Roles } from '../auth/roles.guard';
import { UserRole } from '../schemas/user.schema';
import { UsersService } from './users.service';

class UpdateRoleDto {
    @IsEnum(UserRole)
    role: UserRole;
}

@Controller('users')
@UseGuards(AuthGuard('jwt'), RolesGuard)
@Roles(UserRole.ADMIN)
export class UsersController {
    constructor(private readonly usersService: UsersService) { }

    @Get()
    findAll() {
        return this.usersService.findAll();
    }

    @Delete(':id')
    remove(@Param('id') id: string) {
        return this.usersService.remove(id);
    }

    @Patch(':id/role')
    updateRole(@Param('id') id: string, @Body(ValidationPipe) dto: UpdateRoleDto) {
        return this.usersService.updateRole(id, dto.role);
    }
}
