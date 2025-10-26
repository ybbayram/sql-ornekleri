const fs = require('fs');

// Read the SQL file
const sqlContent = fs.readFileSync('create_database.sql', 'utf8');

// Since we need to use sqlite3, we'll use better-sqlite3 or sql.js
// Let's use sql.js for browser compatibility
// For Node.js, we'll use a different approach

// Using better-sqlite3 for Node.js
try {
    const Database = require('better-sqlite3');
    const db = new Database('database.db');

    // Enable foreign keys
    db.pragma('foreign_keys = ON');

    console.log('Creating tables and inserting data...');

    // Execute the entire SQL script
    try {
        db.exec(sqlContent);
    } catch (err) {
        // Check if it's just an existing data error
        if (err.message.includes('UNIQUE constraint failed')) {
            console.log('Data already exists, continuing...');
        } else {
            throw err;
        }
    }

    // Verify the database was created successfully
    const tables = db.prepare("SELECT name FROM sqlite_master WHERE type='table';").all();
    console.log('\nDatabase created successfully!');
    console.log('Tables created:', tables.map(t => t.name).join(', '));

    // Show some statistics
    const userCount = db.prepare('SELECT COUNT(*) as count FROM users').get().count;
    const postCount = db.prepare('SELECT COUNT(*) as count FROM posts').get().count;
    const tagCount = db.prepare('SELECT COUNT(*) as count FROM tags').get().count;

    console.log('\nSample data inserted:');
    console.log(`- Users: ${userCount}`);
    console.log(`- Posts: ${postCount}`);
    console.log(`- Tags: ${tagCount}`);

    db.close();
    console.log('\nDatabase "database.db" created in the current directory!');
    
} catch (err) {
    if (err.code === 'MODULE_NOT_FOUND') {
        console.error('Please install better-sqlite3: npm install better-sqlite3');
        console.log('\nCreating database with alternative method...');
        
        // Alternative: Use sqlite3 command if available
        const { exec } = require('child_process');
        fs.writeFileSync('temp.sql', sqlContent);
        
        exec('sqlite3 database.db < temp.sql', (error, stdout, stderr) => {
            if (error) {
                console.error('Error:', error.message);
                console.log('\nPlease install sqlite3 command line tool or better-sqlite3 npm package');
                return;
            }
            fs.unlinkSync('temp.sql');
            console.log('Database created successfully!');
        });
    } else {
        console.error('Error:', err.message);
    }
}
