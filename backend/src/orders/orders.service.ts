import { Injectable, NotFoundException } from '@nestjs/common';
import { InjectModel } from '@nestjs/mongoose';
import { Model, Types } from 'mongoose';
import { ConfigService } from '@nestjs/config';
import Stripe from 'stripe';
import { Order, OrderDocument, PaymentMethod } from '../schemas/order.schema';
import { CartService } from '../cart/cart.service';
import { CreateOrderDto, UpdateOrderStatusDto } from './dto/order.dto';

@Injectable()
export class OrdersService {
    private stripe: Stripe;

    constructor(
        @InjectModel(Order.name) private orderModel: Model<OrderDocument>,
        private cartService: CartService,
        private configService: ConfigService,
    ) {
        const stripeKey = this.configService.get<string>('STRIPE_SECRET_KEY');
        if (stripeKey && stripeKey !== 'sk_test_your_stripe_secret_key_here') {
            this.stripe = new Stripe(stripeKey);
        }
    }

    async createOrder(userId: string, createOrderDto: CreateOrderDto): Promise<Order> {
        const order = await this.orderModel.create({
            user: new Types.ObjectId(userId),
            items: createOrderDto.items.map((item) => ({
                product: new Types.ObjectId(item.product),
                quantity: item.quantity,
                price: item.price,
            })),
            totalAmount: createOrderDto.totalAmount,
            deliveryAddress: createOrderDto.deliveryAddress,
            phone: createOrderDto.phone,
            paymentMethod: createOrderDto.paymentMethod,
        });

        // Clear the user's cart after placing the order
        await this.cartService.clearCart(userId);

        return order;
    }

    async createStripePaymentIntent(amount: number): Promise<any> {
        if (!this.stripe) {
            return { message: 'Stripe is not configured. Use cash on delivery.' };
        }

        const paymentIntent = await this.stripe.paymentIntents.create({
            amount: Math.round(amount * 100), // Convert to cents
            currency: 'usd',
            payment_method_types: ['card'],
        });

        return {
            clientSecret: paymentIntent.client_secret,
            paymentIntentId: paymentIntent.id,
        };
    }

    async getUserOrders(userId: string): Promise<Order[]> {
        return this.orderModel
            .find({ user: new Types.ObjectId(userId) })
            .populate('items.product')
            .sort({ createdAt: -1 })
            .exec();
    }

    async getAllOrders(): Promise<Order[]> {
        return this.orderModel
            .find()
            .populate('user')
            .populate('items.product')
            .sort({ createdAt: -1 })
            .exec();
    }

    async getOrderById(id: string): Promise<Order> {
        const order = await this.orderModel
            .findById(id)
            .populate('user')
            .populate('items.product')
            .exec();
        if (!order) {
            throw new NotFoundException('Order not found');
        }
        return order;
    }

    async updateOrderStatus(id: string, updateDto: UpdateOrderStatusDto): Promise<Order> {
        const order = await this.orderModel
            .findByIdAndUpdate(id, { status: updateDto.status }, { new: true })
            .exec();
        if (!order) {
            throw new NotFoundException('Order not found');
        }
        return order;
    }
}
