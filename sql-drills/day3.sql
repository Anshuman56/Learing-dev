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



/*1. How many listings are there in total?*/
select count(*) from listings;

/*2. How many listings per crop?.*/
select crop,count(*) from listings group by crop;
/*3. Total kg per village.*/
select village, sum(quantity_kg) As total_kg from listings group by village;
/* 4.Average price per crop.*/
select crop, avg(price_per_kg) As avg_price_per_kg from listings group by crop;

/* 5.The cheapest tomato price.*/
select crop, min(price_per_kg) from listings where crop like 'tomato' group by crop;
/* 6. How many tomato listings are there? At 2 per page, how many pages? That's the "Page X of Y" math. */
select * from listings where crop like 'tomato' order by price_per_kg limit 2 offset 2; /* 2 pages */