/**
 * Seed script – inserts categories and products into MongoDB Atlas.
 * Run with:  node seed.js
 */

const { MongoClient, ObjectId } = require('mongodb');

const MONGODB_URI =
    'mongodb+srv://alaaeddinesaidani_db_user:LwaAqhOsIVoFqEZv@cluster0.zqisk83.mongodb.net/foodieexpress';

const categories = [
    {
        name: 'Burgers',
        description: 'Juicy beef, chicken and veggie burgers',
        image: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=600&q=80',
    },
    {
        name: 'Pizza',
        description: 'Stone-baked pizzas with fresh toppings',
        image: 'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=600&q=80',
    },
    {
        name: 'Sushi',
        description: 'Fresh sushi rolls and nigiri',
        image: 'https://images.unsplash.com/photo-1553621042-f6e147245754?w=600&q=80',
    },
    {
        name: 'Salads',
        description: 'Healthy and fresh salads',
        image: 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=600&q=80',
    },
    {
        name: 'Desserts',
        description: 'Sweet treats and desserts',
        image: 'https://images.unsplash.com/photo-1551024601-bec78aea704b?w=600&q=80',
    },
    {
        name: 'Drinks',
        description: 'Refreshing beverages and smoothies',
        image: 'https://images.unsplash.com/photo-1544145945-f90425340c7e?w=600&q=80',
    },
];

function products(catMap) {
    return [
        // ---------- Burgers ----------
        {
            name: 'Classic Smash Burger',
            description: 'Double smash patty, cheddar, pickles, special sauce on a brioche bun',
            price: 9.99,
            image: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=600&q=80',
            category: catMap['Burgers'],
            isAvailable: true,
        },
        {
            name: 'BBQ Bacon Burger',
            description: 'Beef patty, crispy bacon, BBQ sauce, caramelised onions, cheddar',
            price: 11.49,
            image: 'https://images.unsplash.com/photo-1594212699903-ec8a3eca50f5?w=600&q=80',
            category: catMap['Burgers'],
            isAvailable: true,
        },
        {
            name: 'Crispy Chicken Burger',
            description: 'Buttermilk fried chicken, coleslaw, hot sauce, brioche bun',
            price: 10.49,
            image: 'https://images.unsplash.com/photo-1606755962773-d324e0a13086?w=600&q=80',
            category: catMap['Burgers'],
            isAvailable: true,
        },
        {
            name: 'Veggie Burger',
            description: 'Black bean & chickpea patty, avocado, tomato, lettuce',
            price: 8.99,
            image: 'https://images.unsplash.com/photo-1520072959219-c595dc870360?w=600&q=80',
            category: catMap['Burgers'],
            isAvailable: true,
        },

        // ---------- Pizza ----------
        {
            name: 'Margherita',
            description: 'San Marzano tomato, fresh mozzarella, basil, extra-virgin olive oil',
            price: 12.99,
            image: 'https://images.unsplash.com/photo-1574071318508-1cdbab80d002?w=600&q=80',
            category: catMap['Pizza'],
            isAvailable: true,
        },
        {
            name: 'Pepperoni',
            description: 'Tomato sauce, mozzarella, generous pepperoni slices',
            price: 14.49,
            image: 'https://images.unsplash.com/photo-1628840042765-356cda07504e?w=600&q=80',
            category: catMap['Pizza'],
            isAvailable: true,
        },
        {
            name: 'BBQ Chicken Pizza',
            description: 'Smoky BBQ base, grilled chicken, red onion, mozzarella, coriander',
            price: 15.49,
            image: 'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=600&q=80',
            category: catMap['Pizza'],
            isAvailable: true,
        },
        {
            name: '4-Cheese Pizza',
            description: 'Mozzarella, gorgonzola, parmesan, fontina on a white base',
            price: 15.99,
            image: 'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=600&q=80',
            category: catMap['Pizza'],
            isAvailable: true,
        },

        // ---------- Sushi ----------
        {
            name: 'Salmon Nigiri (6 pcs)',
            description: 'Hand-pressed sushi rice topped with fresh Atlantic salmon',
            price: 13.99,
            image: 'https://images.unsplash.com/photo-1617196034183-421b4040ed20?w=600&q=80',
            category: catMap['Sushi'],
            isAvailable: true,
        },
        {
            name: 'California Roll (8 pcs)',
            description: 'Crab, avocado and cucumber, rolled in toasted sesame',
            price: 11.99,
            image: 'https://images.unsplash.com/photo-1553621042-f6e147245754?w=600&q=80',
            category: catMap['Sushi'],
            isAvailable: true,
        },
        {
            name: 'Spicy Tuna Roll (8 pcs)',
            description: 'Tuna, sriracha mayo, cucumber, spring onion',
            price: 13.49,
            image: 'https://images.unsplash.com/photo-1599487489416-da2e3f8ae8c1?w=600&q=80',
            category: catMap['Sushi'],
            isAvailable: true,
        },

        // ---------- Salads ----------
        {
            name: 'Caesar Salad',
            description: 'Romaine lettuce, parmesan, croutons, classic Caesar dressing',
            price: 9.49,
            image: 'https://images.unsplash.com/photo-1550304943-4f24f54ddde9?w=600&q=80',
            category: catMap['Salads'],
            isAvailable: true,
        },
        {
            name: 'Greek Salad',
            description: 'Tomatoes, cucumber, olives, feta cheese, red onion, oregano',
            price: 8.99,
            image: 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=600&q=80',
            category: catMap['Salads'],
            isAvailable: true,
        },
        {
            name: 'Avocado & Quinoa Bowl',
            description: 'Quinoa, avocado, cherry tomatoes, edamame, tahini dressing',
            price: 11.49,
            image: 'https://images.unsplash.com/photo-1562802378-063ec186a863?w=600&q=80',
            category: catMap['Salads'],
            isAvailable: true,
        },

        // ---------- Desserts ----------
        {
            name: 'Chocolate Lava Cake',
            description: 'Warm dark-chocolate cake with a molten centre, served with vanilla ice cream',
            price: 7.49,
            image: 'https://images.unsplash.com/photo-1606313564200-e75d5e30476c?w=600&q=80',
            category: catMap['Desserts'],
            isAvailable: true,
        },
        {
            name: 'New York Cheesecake',
            description: 'Creamy classic cheesecake on a buttery graham-cracker crust',
            price: 6.99,
            image: 'https://images.unsplash.com/photo-1565958011703-44f9829ba187?w=600&q=80',
            category: catMap['Desserts'],
            isAvailable: true,
        },
        {
            name: 'Tiramisu',
            description: 'Layers of espresso-soaked savoiardi, mascarpone and cocoa',
            price: 7.99,
            image: 'https://images.unsplash.com/photo-1571877227200-a0d98ea607e9?w=600&q=80',
            category: catMap['Desserts'],
            isAvailable: true,
        },

        // ---------- Drinks ----------
        {
            name: 'Mango Smoothie',
            description: 'Fresh mango, coconut milk, lime, honey',
            price: 5.49,
            image: 'https://images.unsplash.com/photo-1553530979-212523e5a39b?w=600&q=80',
            category: catMap['Drinks'],
            isAvailable: true,
        },
        {
            name: 'Sparkling Lemonade',
            description: 'Freshly squeezed lemons, sparkling water, mint',
            price: 4.49,
            image: 'https://images.unsplash.com/photo-1544145945-f90425340c7e?w=600&q=80',
            category: catMap['Drinks'],
            isAvailable: true,
        },
        {
            name: 'Iced Matcha Latte',
            description: 'Ceremonial grade matcha, oat milk, agave, poured over ice',
            price: 5.99,
            image: 'https://images.unsplash.com/photo-1515823064-d6e0c04616a7?w=600&q=80',
            category: catMap['Drinks'],
            isAvailable: true,
        },
    ];
}

async function seed() {
    const client = new MongoClient(MONGODB_URI);

    try {
        await client.connect();
        console.log('✅  Connected to MongoDB Atlas');

        const db = client.db('foodieexpress');
        const categoriesCol = db.collection('categories');
        const productsCol = db.collection('products');

        // ── Clear existing data ──────────────────────────────────────────
        await categoriesCol.deleteMany({});
        await productsCol.deleteMany({});
        console.log('🗑️   Cleared existing categories and products');

        // ── Insert categories ────────────────────────────────────────────
        const catResult = await categoriesCol.insertMany(categories);
        console.log(`📁  Inserted ${catResult.insertedCount} categories`);

        // Build name → ObjectId map
        const catMap = {};
        for (const [idx, cat] of categories.entries()) {
            catMap[cat.name] = catResult.insertedIds[idx];
        }

        // ── Insert products ──────────────────────────────────────────────
        const prodResult = await productsCol.insertMany(products(catMap));
        console.log(`🍔  Inserted ${prodResult.insertedCount} products`);

        console.log('\n🎉  Seeding complete! Your FoodieExpress app is ready.');
    } catch (err) {
        console.error('❌  Seed error:', err);
    } finally {
        await client.close();
    }
}

seed();
