
// E-Commerce DBMS - MongoDB CRUD Operations (Customer collection)
// Run in mongosh

use ecommerce;

// Create collection
db.createCollection('Customer');

// ---------------- CREATE ----------------
db.Customer.insertOne({
  Customer_id: 1,
  Customer_name: 'yash',
  Email: 'yash04@gmail.com',
  Phone: '1234567893',
  Address: 'panvel'
});

db.Customer.insertMany([
  {
    Customer_id: 2,
    Customer_name: 'Rohan',
    Email: 'rohan34@gmail.com',
    Phone: '7654321876',
    Address: 'uran'
  },
  {
    Customer_id: 3,
    Customer_name: 'ashit',
    Email: 'ashit22@gmail.com',
    Phone: '123445323',
    Address: 'Vashi'
  }
]);

// ---------------- READ ----------------
db.Customer.find();

// ---------------- UPDATE ----------------
db.Customer.updateOne({ Customer_id: 1 }, { $set: { Phone: 9999999999 } });
db.Customer.find();

// ---------------- DELETE ----------------
db.Customer.deleteOne({ Customer_id: 2 });
db.Customer.find();
