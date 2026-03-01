import { Injectable, NotFoundException } from '@nestjs/common';
import { InjectModel } from '@nestjs/mongoose';
import { Model } from 'mongoose';
import { User, UserDocument, UserRole } from '../schemas/user.schema';

@Injectable()
export class UsersService {
    constructor(
        @InjectModel(User.name) private userModel: Model<UserDocument>,
    ) { }

    async findAll(): Promise<Omit<UserDocument, 'password'>[]> {
        return this.userModel.find().select('-password').sort({ createdAt: -1 }).exec();
    }

    async remove(id: string): Promise<void> {
        const result = await this.userModel.findByIdAndDelete(id).exec();
        if (!result) {
            throw new NotFoundException('User not found');
        }
    }

    async updateRole(id: string, role: UserRole): Promise<UserDocument> {
        const user = await this.userModel
            .findByIdAndUpdate(id, { role }, { new: true })
            .select('-password')
            .exec();
        if (!user) {
            throw new NotFoundException('User not found');
        }
        return user;
    }
}
