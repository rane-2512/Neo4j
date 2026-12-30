CREATE
(b1:Book {name:'Harry Potter', genre:'Fantasy'}),
(b2:Book {name:'Lord of the Rings', genre:'Adventure'}),
(b3:Book {name:'The Hobbit', genre:'Fantasy'}),
(m1:Member {name:'Emma', joining_date:date('2024-01-10')}),
(m2:Member {name:'Jack', joining_date:date('2024-03-15')}),
(m3:Member {name:'Sophie', joining_date:date('2024-05-20')}),
(m4:Member {name:'David', joining_date:date('2024-07-01')});

MATCH (m:Member {name:'Emma'}), (b:Book {name:'Harry Potter'})
CREATE (m)-[:BORROWED {date:date('2024-08-01')}]->(b);

MATCH (m:Member {name:'Emma'}), (b:Book {name:'The Hobbit'})
CREATE (m)-[:BORROWED {date:date('2024-08-05')}]->(b);

MATCH (m:Member {name:'Jack'}), (b:Book {name:'Lord of the Rings'})
CREATE (m)-[:BORROWED {date:date('2024-08-10')}]->(b);
MATCH (m:Member {name:'Sophie'}), (b:Book {name:'Harry Potter'})
CREATE (m)-[:BORROWED {date:date('2024-08-15')}]->(b);

MATCH (m:Member {name:'Emma'})-[:BORROWED]->(b:Book)
RETURN b.name AS Book;

MATCH (m:Member)
WHERE NOT (m)-[:BORROWED]->(:Book)
RETURN m.name AS Member;

MATCH (m:Member)-[:BORROWED]->(b:Book)
WITH b, COUNT(m) AS total
WHERE total > 1
RETURN b.name AS Book, total AS TimesBorrowed;
