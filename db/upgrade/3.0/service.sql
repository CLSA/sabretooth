SELECT "Updating services" AS "";

UPDATE service SET restricted = 0
WHERE subject = "site"
AND method = "GET";

INSERT IGNORE INTO service (subject, method, resource, restricted) VALUES
("role", "GET", 1, 1),
("role", "PATCH", 1, 1);
