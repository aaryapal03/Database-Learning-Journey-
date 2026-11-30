
// Create / Switch Database
use collegeDB


// Create Collection
db.createCollection("students")


// CREATE OPERATIONS
// Insert One Document
db.students.insertOne({student_id:101,name:"Aarya",age:18,city:"Panvel",course:"BCA",marks:92})

// Insert Multiple Documents
db.students.insertMany([
{student_id:102,name:"Rahul",age:19,city:"Mumbai",course:"BCA",marks:85},
{student_id:103,name:"Sneha",age:18,city:"Pune",course:"BSc",marks:78},
{student_id:104,name:"Amit",age:20,city:"Mumbai",course:"BCA",marks:88},
{student_id:105,name:"Priya",age:19,city:"Panvel",course:"BCom",marks:95}
])


// READ OPERATIONS
// Display All Documents
db.students.find()

// Display One Document
db.students.findOne()

// Find by Condition
db.students.find({city:"Mumbai"})

// Find Multiple Conditions
db.students.find({course:"BCA",city:"Panvel"})

// Display Selected Fields
db.students.find({},{name:1,marks:1,_id:0})

// Count Total Documents
db.students.countDocuments()


// UPDATE OPERATIONS
// Update One Document
db.students.updateOne(
{student_id:101},
{$set:{marks:96}}
)

// Update Multiple Documents
db.students.updateMany(
{city:"Mumbai"},
{$set:{course:"BCA DS"}}
)

// Replace Entire Document
db.students.replaceOne(
{student_id:103},
{
student_id:103,
name:"Sneha",
age:19,
city:"Pune",
course:"BSc IT",
marks:82
}
)


// DELETE OPERATIONS
// Delete One Document
db.students.deleteOne({student_id:105})

// Delete Multiple Documents
db.students.deleteMany({city:"Mumbai"})

// Delete All Documents
db.students.deleteMany({})


// Display Final Collection
db.students.find()
