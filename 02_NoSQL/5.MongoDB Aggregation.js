
// Create / Switch Database
use collegeDB


// Create Collection
db.createCollection("students")


// Insert Sample Documents
db.students.insertMany([
{student_id:101,name:"Aarya",city:"Panvel",course:"BCA",marks:92},
{student_id:102,name:"Rahul",city:"Mumbai",course:"BCA",marks:85},
{student_id:103,name:"Sneha",city:"Pune",course:"BSc",marks:78},
{student_id:104,name:"Amit",city:"Mumbai",course:"BCA",marks:88},
{student_id:105,name:"Priya",city:"Panvel",course:"BCom",marks:95},
{student_id:106,name:"Rohan",city:"Mumbai",course:"BCA",marks:80},
{student_id:107,name:"Anjali",city:"Pune",course:"BSc",marks:90}
])


// $match
// Filter Documents
db.students.aggregate([
{$match:{marks:{$gte:85}}}])


// $group with COUNT
db.students.aggregate([{$group:{_id:"$city",total_students:{$sum:1}}}])


// $group with SUM
db.students.aggregate([{$group:{_id:"$city",total_marks:{$sum:"$marks"}}}])


// $group with AVG
db.students.aggregate([{$group:{_id:"$city",average_marks:{$avg:"$marks"}}}])


// $group with MIN
db.students.aggregate([{$group:{_id:"$city",minimum_marks:{$min:"$marks"}}}])


// $group with MAX
db.students.aggregate([{$group:{_id:"$city",maximum_marks:{$max:"$marks"}}}])


// $project
// Display Required Fields
db.students.aggregate([{$project:{_id:0,name:1,city:1,marks:1}}])


// $sort
// Ascending Order
db.students.aggregate([{$sort:{marks:1}}])


// $sort
// Descending Order
db.students.aggregate([{$sort:{marks:-1}}])


// $limit
db.students.aggregate([{$limit:3}])


// $skip
db.students.aggregate([{$skip:2}])


// Aggregation Pipeline Example 1
// Match + Sort
db.students.aggregate([{$match:{marks:{$gte:80}}},{$sort:{marks:-1}}])


// Aggregation Pipeline Example 2
// Match + Group
db.students.aggregate([{$match:{marks:{$gte:80}}},{$group:{_id:"$city",total_students:{$sum:1}}}])


// Aggregation Pipeline Example 3
// Match + Group + Sort
db.students.aggregate([{$match:{marks:{$gte:80}}},{$group:{_id:"$city"average_marks:{$avg:"$marks"}}},{$sort:{average_marks:-1}}])


// Aggregation Pipeline Example 4
// Project + Sort + Limit
db.students.aggregate([{$project:{_id:0,name:1,city:1,marks:1}},{$sort:{marks:-1}},{$limit:5}])


// Display Collection
db.students.find()
