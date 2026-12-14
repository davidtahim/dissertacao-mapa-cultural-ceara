-- Card ID: 40
-- Name: Editais
-- Display: scalar
-- Collection ID: 5

SELECT COUNT(*) AS "count" FROM "public"."opportunity" WHERE "public"."opportunity"."create_timestamp" >= timestamp '2015-05-20 00:00:00.000' AND "public"."opportunity"."create_timestamp" < timestamp '2025-05-14 00:00:00.000';
