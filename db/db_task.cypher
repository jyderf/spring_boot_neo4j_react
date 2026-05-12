
MATCH (n) DETACH DELETE n;
CREATE (u1:User {id: "1", name: "Juan"}),
       (u2:User {id: "2", name: "María"}),
       (u3:User {id: "3", name: "Carlos"}),
       (t1:Task {id: "101", title: "Pagar facturas", completed: false}),
       (t2:Task {id: "102", title: "Enviar informe", completed: true}),
       (t3:Task {id: "103", title: "Llamar al cliente", completed: false}),
       (u1)-[:ASIGNADO_A]->(t1),
       (u2)-[:ASIGNADO_A]->(t2),
       (u3)-[:ASIGNADO_A]->(t3);
MATCH (n) OPTIONAL MATCH (n)-[r]->(m) RETURN n, r, m;

ALTER USER neo4j SET PASSWORD '12345678';