// Show All Databases
show dbs

// Create / Switch Database
use collegeDB

// Show Current Database
db

// Create Collection
db.createCollection("students")

// Show Collections
show collections

// Insert One Document
db.students.insertOne({student_id:101,name:"Aarya",age:18,city:"Panvel",course:"BCA"})

// Insert Multiple Documents
db.students.insertMany([
{student_id:102,name:"Rahul",age:19,city:"Mumbai",course:"BCA"},
{student_id:103,name:"Sneha",age:18,city:"Pune",course:"BSc"},
{student_id:104,name:"Amit",age:20,city:"Navi Mumbai",course:"BCA"}
])


// Display All Documents
db.students.find()


// Display One Document
db.students.findOne()


// Count Documents
db.students.countDocuments()


// Drop Collection
db.students.drop()


// Drop Current Database
db.dropDatabase()

// Show Databases Again
show dbs
