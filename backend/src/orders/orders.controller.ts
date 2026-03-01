import { Controller, Get, Post, Put, Body, Param, UseGuards, Request, ValidationPipe } from '@nestjs/common';
import { AuthGuard } from '@nestjs/passport';
import { OrdersService } from './orders.service';
import { CreateOrderDto, UpdateOrderStatusDto } from './dto/order.dto';
import { RolesGuard, Roles } from '../auth/roles.guard';
import { UserRole } from '../schemas/user.schema';

@Controller('orders')
@UseGuards(AuthGuard('jwt'))
export class OrdersController {
    constructor(private readonly ordersService: OrdersService) { }

    @Post()
    createOrder(@Request() req, @Body(ValidationPipe) createOrderDto: CreateOrderDto) {
        return this.ordersService.createOrder(req.user.userId, createOrderDto);
    }

    @Post('stripe/payment-intent')
    createPaymentIntent(@Body('amount') amount: number) {
        return this.ordersService.createStripePaymentIntent(amount);
    }

    @Get()
    getUserOrders(@Request() req) {
        return this.ordersService.getUserOrders(req.user.userId);
    }

    @Get('all')
    @UseGuards(RolesGuard)
    @Roles(UserRole.ADMIN)
    getAllOrders() {
        return this.ordersService.getAllOrders();
    }

    @Get(':id')
    getOrderById(@Param('id') id: string) {
        return this.ordersService.getOrderById(id);
    }

    @Put(':id/status')
    @UseGuards(RolesGuard)
    @Roles(UserRole.ADMIN)
    updateOrderStatus(@Param('id') id: string, @Body(ValidationPipe) updateDto: UpdateOrderStatusDto) {
        return this.ordersService.updateOrderStatus(id, updateDto);
    }
}
