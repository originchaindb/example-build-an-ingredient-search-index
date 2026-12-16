-- Build an ingredient search index
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.recipes (id TEXT PRIMARY KEY, body TEXT, minutes_text TEXT);

INSERT INTO unishop.recipes VALUES ('A', 'chickpea salad', 'quick'), ('B', 'chickpea stew', 'slow'), ('C', 'carrot soup', 'quick');

SELECT id, body
FROM unishop.recipes
WHERE body LIKE '%chickpea%'
ORDER BY id;

SELECT id, body
FROM unishop.recipes
WHERE minutes_text = 'quick'
AND body LIKE '%chickpea%';
