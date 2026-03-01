/**
 * Creates the admin user: admin@gmail.com / admin00
 * Run with: node create-admin.js
 */

const { MongoClient } = require('mongodb');
const bcrypt = require('bcrypt');

const MONGODB_URI =
    'mongodb+srv://alaaeddinesaidani_db_user:LwaAqhOsIVoFqEZv@cluster0.zqisk83.mongodb.net/foodieexpress';

async function createAdmin() {
    const client = new MongoClient(MONGODB_URI);
    try {
        await client.connect();
        console.log('✅  Connected to MongoDB Atlas');

        const db = client.db('foodieexpress');
        const usersCol = db.collection('users');

        // Check if admin already exists
        const existing = await usersCol.findOne({ email: 'admin@gmail.com' });
        if (existing) {
            console.log('⚠️   Admin user already exists, updating password and role...');
            const hashedPassword = await bcrypt.hash('admin00', 10);
            await usersCol.updateOne(
                { email: 'admin@gmail.com' },
                { $set: { password: hashedPassword, role: 'admin', name: 'Admin' } }
            );
            console.log('✅  Admin user updated!');
        } else {
            const hashedPassword = await bcrypt.hash('admin00', 10);
            await usersCol.insertOne({
                name: 'Admin',
                email: 'admin@gmail.com',
                password: hashedPassword,
                role: 'admin',
                createdAt: new Date(),
            });
            console.log('✅  Admin user created!');
        }

        console.log('\n📋  Admin credentials:');
        console.log('    Email   : admin@gmail.com');
        console.log('    Password: admin00');
        console.log('    Role    : admin');
    } catch (err) {
        console.error('❌  Error:', err);
    } finally {
        await client.close();
    }
}

createAdmin();
