import { IsNotEmpty, IsEnum, IsOptional, IsArray, ValidateNested, IsNumber, Min } from 'class-validator';
import { Type } from 'class-transformer';
import { PaymentMethod } from '../../schemas/order.schema';


export class OrderItemDto {
    @IsNotEmpty()
    product: string;

    @IsNumber()
    @Min(1)
    quantity: number;

    @IsNumber()
    @Min(0)
    price: number;
}

export class CreateOrderDto {
    @IsArray()
    @ValidateNested({ each: true })
    @Type(() => OrderItemDto)
    items: OrderItemDto[];

    @IsNumber()
    @Min(0)
    totalAmount: number;

    @IsNotEmpty()
    deliveryAddress: string;

    @IsOptional()
    phone?: string;

    @IsEnum(PaymentMethod)
    paymentMethod: PaymentMethod;
}

export class UpdateOrderStatusDto {
    @IsEnum(['pending', 'confirmed', 'preparing', 'delivered', 'cancelled'])
    status: string;
}
