// Create / Switch Database
use collegeDB


// Create Collection
db.createCollection("students")


// Insert Sample Documents
db.students.insertMany([
{student_id:101,name:"Aarya",age:18,city:"Panvel",course:"BCA",marks:92,hobbies:["Coding","Reading"]},
{student_id:102,name:"Rahul",age:19,city:"Mumbai",course:"BCA",marks:85,hobbies:["Cricket","Music"]},
{student_id:103,name:"Sneha",age:18,city:"Pune",course:"BSc",marks:78,hobbies:["Drawing","Reading"]},
{student_id:104,name:"Amit",age:20,city:"Mumbai",course:"BCA",marks:88,hobbies:["Coding","Gaming"]},
{student_id:105,name:"Priya",age:19,city:"Panvel",course:"BCom",marks:95,hobbies:["Music","Dance"]}
])


// COMPARISON OPERATORS
// Equal To ($eq)
db.students.find({marks:{$eq:92}})

// Not Equal To ($ne)
db.students.find({city:{$ne:"Mumbai"}})

// Greater Than ($gt)
db.students.find({marks:{$gt:85}})

// Greater Than or Equal To ($gte)
db.students.find({marks:{$gte:90}})

// Less Than ($lt)
db.students.find({marks:{$lt:90}})

// Less Than or Equal To ($lte)
db.students.find({marks:{$lte:85}})

// IN Operator ($in)
db.students.find({city:{$in:["Mumbai","Panvel"]}})

// NOT IN Operator ($nin)
db.students.find({city:{$nin:["Mumbai","Panvel"]}})


// LOGICAL OPERATORS
// AND Operator ($and)
db.students.find({$and:[{city:"Mumbai"},{marks:{$gt:80}}]})

// OR Operator ($or)
db.students.find({$or:[{city:"Pune"},{marks:{$gt:90}}]})

// NOT Operator ($not)
db.students.find({marks:{$not:{$gt:90}}})

// NOR Operator ($nor)
db.students.find({$nor:[{city:"Mumbai"},{marks:{$lt:80}}]})


// ELEMENT OPERATORS
// EXISTS Operator ($exists)
db.students.find({city:{$exists:true}})

// TYPE Operator ($type)
db.students.find({marks:{$type:"int"}})


// ARRAY OPERATORS
// ALL Operator ($all)
db.students.find({hobbies:{$all:["Coding"]}})

// SIZE Operator ($size)
db.students.find({hobbies:{$size:2}})


// PROJECTION
// Display Only Name and Marks
db.students.find({},{name:1,marks:1,_id:0})

// Exclude City
db.students.find({},{city:0})


// SORTING
// Ascending Order
db.students.find().sort({marks:1})

// Descending Order
db.students.find().sort({marks:-1})


// LIMIT
db.students.find().limit(3)


// SKIP
db.students.find().skip(2)


// SORT + LIMIT
db.students.find().sort({marks:-1}).limit(3)


// SKIP + LIMIT
db.students.find().skip(2).limit(2)


// COMPLEX QUERY
db.students.find({city:{$in:["Mumbai","Panvel"]},marks:{$gte:85}}).sort({marks:-1}).limit(3)


// Display All Documents
db.students.find()
