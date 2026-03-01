import { Injectable, NotFoundException } from '@nestjs/common';
import { InjectModel } from '@nestjs/mongoose';
import { Model } from 'mongoose';
import { Product, ProductDocument } from '../schemas/product.schema';
import { CreateProductDto, UpdateProductDto } from './dto/product.dto';

@Injectable()
export class ProductsService {
    constructor(
        @InjectModel(Product.name) private productModel: Model<ProductDocument>,
    ) { }

    async create(createProductDto: CreateProductDto): Promise<Product> {
        return this.productModel.create(createProductDto);
    }

    async findAll(categoryId?: string): Promise<Product[]> {
        const filter: any = {};
        if (categoryId) {
            filter.category = categoryId;
        }
        return this.productModel.find(filter).populate('category').exec();
    }

    async findOne(id: string): Promise<Product> {
        const product = await this.productModel.findById(id).populate('category').exec();
        if (!product) {
            throw new NotFoundException('Product not found');
        }
        return product;
    }

    async update(id: string, updateProductDto: UpdateProductDto): Promise<Product> {
        const product = await this.productModel
            .findByIdAndUpdate(id, updateProductDto, { new: true })
            .populate('category')
            .exec();
        if (!product) {
            throw new NotFoundException('Product not found');
        }
        return product;
    }

    async remove(id: string): Promise<void> {
        const result = await this.productModel.findByIdAndDelete(id).exec();
        if (!result) {
            throw new NotFoundException('Product not found');
        }
    }

    async search(query: string): Promise<Product[]> {
        return this.productModel
            .find({
                $or: [
                    { name: { $regex: query, $options: 'i' } },
                    { description: { $regex: query, $options: 'i' } },
                ],
            })
            .populate('category')
            .exec();
    }
}
