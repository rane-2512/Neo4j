============================================================
PRACTICAL 2: UNIVERSITY COURSE MANAGEMENT SYSTEM
============================================================

Aim: To create a University Course Management System using Neo4j.

STEP 1: CREATE STUDENTS, COURSES AND PROFESSOR

CREATE
(s1:Student {name:'Arun', age:20}),
(s2:Student {name:'Bala', age:21}),
(c1:Course {name:'CSE'}),
(c2:Course {name:'IT'}),
(p:Professor {name:'Dr. Smith'});

Expected Output:
Nodes created: 5
Properties set: 5

STEP 2: CREATE RELATIONSHIPS

MATCH (s:Student {name:'Arun'}), (c:Course {name:'CSE'})
CREATE (s)-[:ENROLLED_IN]->(c);

MATCH (s:Student {name:'Bala'}), (c:Course {name:'IT'})
CREATE (s)-[:ENROLLED_IN]->(c);

MATCH (p:Professor {name:'Dr. Smith'}), (c:Course)
CREATE (p)-[:TEACHES]->(c);

Expected Output:
Relationships created: 1, 1 and 2 (4 total)

STEP 3: EXECUTE QUERIES

Q1. Find all students and the courses they are enrolled in.

MATCH (s:Student)-[:ENROLLED_IN]->(c:Course)
RETURN s.name AS Student, c.name AS Course;

Output:
Student    Course
Arun       CSE
Bala       IT

Q2. Find which courses are taught by Dr. Smith.

MATCH (p:Professor {name:'Dr. Smith'})-[:TEACHES]->(c:Course)
RETURN c.name AS Course;

Output:
Course
CSE
IT

Q3. Find students enrolled in a course taught by Dr. Smith.

MATCH (s:Student)-[:ENROLLED_IN]->(c:Course)<-[:TEACHES]-(p:Professor {name:'Dr. Smith'})
RETURN s.name AS Student;

Output:
Student
Arun
Bala

Q4. Find which course Bala enrolled in.

MATCH (s:Student {name:'Bala'})-[:ENROLLED_IN]->(c:Course)
RETURN c.name AS Course;

Output:
Course
IT

Q5. Find all students enrolled in CSE.

MATCH (s:Student)-[:ENROLLED_IN]->(c:Course {name:'CSE'})
RETURN s.name AS Student;

Output:
Student
Arun

Q6. Find all students enrolled in IT.

MATCH (s:Student)-[:ENROLLED_IN]->(c:Course {name:'IT'})
RETURN s.name AS Student;

Output:
Student
Bala

Q7. Find the professor teaching Arun's course.

MATCH (s:Student {name:'Arun'})-[:ENROLLED_IN]->(c:Course)<-[:TEACHES]-(p:Professor)
RETURN p.name AS Professor, c.name AS Course;

Output:
Professor    Course
Dr. Smith    CSE

Q8. Show complete system details.

MATCH (s:Student)-[:ENROLLED_IN]->(c:Course)<-[:TEACHES]-(p:Professor)
RETURN s.name AS Student, s.age AS Age,
       c.name AS Course, p.name AS Professor;

Output:
Student    Age    Course    Professor
Arun       20     CSE       Dr. Smith
Bala       21     IT        Dr. Smith

Q9. List all students.

MATCH (s:Student)
RETURN s.name AS Student, s.age AS Age;

Output:
Student    Age
Arun       20
Bala       21

Q10. Drop the database (execute only after completing all practicals).

:use system
DROP DATABASE neo4j;

Expected Output:
Database neo4j dropped.
