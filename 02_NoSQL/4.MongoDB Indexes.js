
// Create / Switch Database
use collegeDB

// Create Collection
db.createCollection("students")

// Insert Sample Documents
db.students.insertMany([
{student_id:101,name:"Aarya",age:18,city:"Panvel",course:"BCA",marks:92,email:"aarya@gmail.com"},
{student_id:102,name:"Rahul",age:19,city:"Mumbai",course:"BCA",marks:85,email:"rahul@gmail.com"},
{student_id:103,name:"Sneha",age:18,city:"Pune",course:"BSc",marks:78,email:"sneha@gmail.com"},
{student_id:104,name:"Amit",age:20,city:"Mumbai",course:"BCA",marks:88,email:"amit@gmail.com"},
{student_id:105,name:"Priya",age:19,city:"Panvel",course:"BCom",marks:95,email:"priya@gmail.com"}
])


// CREATE SINGLE FIELD INDEX
// Create Index on Name
db.students.createIndex({name:1})

// Create Index on Marks (Descending)
db.students.createIndex({marks:-1})


// CREATE COMPOUND INDEX
// Index on City and Course
db.students.createIndex({city:1,course:1})


// CREATE UNIQUE INDEX
// Prevent Duplicate Email
db.students.createIndex({email:1},{unique:true})


// CREATE TEXT INDEX
// Text Search on Name
db.students.createIndex({name:"text"})


// VIEW INDEXES
// Show All Indexes
db.students.getIndexes()


// USING INDEXED FIELDS
// Search by Name
db.students.find({name:"Aarya"})

// Search by Marks
db.students.find({marks:{$gte:90}})

// Search by City and Course
db.students.find({city:"Mumbai",course:"BCA"})

// Text Search
db.students.find({$text:{$search:"Aarya"}})


// DROP INDEX
// Drop Single Index
db.students.dropIndex({name:1})


// DROP ALL INDEXES
// Drop All Custom Indexes
db.students.dropIndexes()


// Display All Documents
db.students.find()
