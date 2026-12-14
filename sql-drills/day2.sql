CREATE TABLE listings (
  id SERIAL PRIMARY KEY,          -- numbers made automatically, like MongoDB's _id
  crop TEXT NOT NULL,
  village TEXT NOT NULL,
  quantity_kg INTEGER NOT NULL,
  price_per_kg INTEGER NOT NULL
);

INSERT INTO listings (crop, village, quantity_kg, price_per_kg) VALUES
  ('tomato', 'Pipili', 50, 30),
  ('brinjal', 'Pipili', 20, 25),
  ('tomato', 'Angul', 100, 28),
  ('potato', 'Angul', 200, 18),
  ('onion', 'Talcher', 80, 35),
  ('tomato', 'Talcher', 30, 32);

  INSERT INTO listings (crop, village, quantity_kg, price_per_kg) VALUES
  ('brinjal','Angul',40,22),('onion','Pipili',60,34),('potato','Talcher',150,17),
  ('tomato','Pipili',70,29),('brinjal','Talcher',25,26),('onion','Angul',90,33);



/*1. Page 1, 4 per page, cheapest first.*/
select * from listings order by price_per_kg;
select * from listings order by price_per_kg limit 4;
/*2. Page 2 and page 3, same order.*/
select * from listings order by price_per_kg limit 4 offset 4;
select * from listings order by price_per_kg limit 4 offset 8;
/*3. Page 2 with 5 per page. Use the formula; don't guess.*/
select * from listings order by price_per_kg limit 5 offset 5;
/* 4.Tomatoes only, 2 per page, page 2. Where does WHERE go: before or after ORDER BY?*/
/* where goes before the order by*/
select * from listings where crop like 'tomato' order by price_per_kg limit 2 offset 2;
/* 5.Answer in one line: why must ORDER BY come with LIMIT/OFFSET? (Hint: without ORDER BY, Postgres doesn't promise any order.)*/
/* I think it will give an order of the data so it will come with limit and offset */