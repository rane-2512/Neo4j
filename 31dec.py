CREATE (:Customer {id:1, name:"Rahul", city:"Pune"});
CREATE (:Customer {id:2, name:"Priya", city:"Mumbai"});

CREATE (:Product {id:101, name:"Laptop", price:55000});
CREATE (:Product {id:102, name:"Mobile", price:20000});
CREATE (:Product {id:103, name:"Headphones", price:2000});

CREATE (:Category {name:"Electronics"});
CREATE (:Category {name:"Accessories"});

CREATE (:Order {order_id:501, amount:55000});
CREATE (:Order {order_id:502, amount:22000});

MATCH (c:Customer {id:1}),
      (p:Product {id:101})
CREATE (c)-[:PURCHASED]->(p);

MATCH (c:Customer {id:2}),
      (p:Product {id:102})
CREATE (c)-[:PURCHASED]->(p);

MATCH (p:Product {id:101}),
      (cat:Category {name:"Electronics"})
CREATE (p)-[:BELONGS_TO]->(cat);

MATCH (p:Product {id:102}),
      (cat:Category {name:"Electronics"})
CREATE (p)-[:BELONGS_TO]->(cat);

MATCH (p:Product {id:103}),
      (cat:Category {name:"Accessories"})
CREATE (p)-[:BELONGS_TO]->(cat);

