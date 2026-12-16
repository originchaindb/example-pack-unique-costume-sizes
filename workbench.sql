-- Pack unique costume sizes
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.wardrobe (id TEXT PRIMARY KEY, fit TEXT, actor TEXT);

INSERT INTO unishop.wardrobe VALUES ('Coat', 'Large', 'Dara'), ('Cape', 'Small', 'Aman'), ('Hat', 'Large', 'Lina'), ('Vest', 'Medium', 'Gio');

SELECT id, fit, actor
FROM unishop.wardrobe
ORDER BY id;

SELECT DISTINCT fit
FROM unishop.wardrobe
ORDER BY fit;
