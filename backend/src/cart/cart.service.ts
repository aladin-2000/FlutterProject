import { Injectable, NotFoundException } from '@nestjs/common';
import { InjectModel } from '@nestjs/mongoose';
import { Model, Types } from 'mongoose';
import { Cart, CartDocument } from '../schemas/cart.schema';
import { AddToCartDto, UpdateCartItemDto } from './dto/cart.dto';

@Injectable()
export class CartService {
    constructor(
        @InjectModel(Cart.name) private cartModel: Model<CartDocument>,
    ) { }

    async getCart(userId: string): Promise<Cart> {
        let cart = await this.cartModel
            .findOne({ user: new Types.ObjectId(userId) })
            .populate('items.product')
            .exec();

        if (!cart) {
            cart = await this.cartModel.create({ user: new Types.ObjectId(userId), items: [] });
        }

        return cart;
    }

    async addToCart(userId: string, addToCartDto: AddToCartDto): Promise<Cart> {
        let cart = await this.cartModel.findOne({ user: new Types.ObjectId(userId) });

        if (!cart) {
            cart = await this.cartModel.create({
                user: new Types.ObjectId(userId),
                items: [{ product: new Types.ObjectId(addToCartDto.productId), quantity: addToCartDto.quantity }],
            });
        } else {
            const existingItem = cart.items.find(
                (item) => item.product.toString() === addToCartDto.productId,
            );

            if (existingItem) {
                existingItem.quantity += addToCartDto.quantity;
            } else {
                cart.items.push({
                    product: new Types.ObjectId(addToCartDto.productId),
                    quantity: addToCartDto.quantity,
                } as any);
            }

            await cart.save();
        }

        return (await this.cartModel
            .findById(cart._id)
            .populate('items.product')
            .exec())!;
    }

    async updateCartItem(userId: string, productId: string, updateDto: UpdateCartItemDto): Promise<Cart> {
        const cart = await this.cartModel.findOne({ user: new Types.ObjectId(userId) });
        if (!cart) {
            throw new NotFoundException('Cart not found');
        }

        const item = cart.items.find((item) => item.product.toString() === productId);
        if (!item) {
            throw new NotFoundException('Item not found in cart');
        }

        item.quantity = updateDto.quantity;
        await cart.save();

        return (await this.cartModel
            .findById(cart._id)
            .populate('items.product')
            .exec())!;
    }

    async removeFromCart(userId: string, productId: string): Promise<Cart> {
        const cart = await this.cartModel.findOne({ user: new Types.ObjectId(userId) });
        if (!cart) {
            throw new NotFoundException('Cart not found');
        }

        cart.items = cart.items.filter((item) => item.product.toString() !== productId);
        await cart.save();

        return (await this.cartModel
            .findById(cart._id)
            .populate('items.product')
            .exec())!;
    }

    async clearCart(userId: string): Promise<void> {
        await this.cartModel.findOneAndUpdate(
            { user: new Types.ObjectId(userId) },
            { items: [] },
        );
    }
}
