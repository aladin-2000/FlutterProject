import { IsNotEmpty, IsNumber, IsOptional, IsBoolean, Min } from 'class-validator';

export class CreateProductDto {
    @IsNotEmpty()
    name: string;

    @IsOptional()
    description?: string;

    @IsNumber()
    @Min(0)
    price: number;

    @IsOptional()
    image?: string;

    @IsNotEmpty()
    category: string;

    @IsOptional()
    @IsBoolean()
    isAvailable?: boolean;
}

export class UpdateProductDto {
    @IsOptional()
    name?: string;

    @IsOptional()
    description?: string;

    @IsOptional()
    @IsNumber()
    @Min(0)
    price?: number;

    @IsOptional()
    image?: string;

    @IsOptional()
    category?: string;

    @IsOptional()
    @IsBoolean()
    isAvailable?: boolean;
}
