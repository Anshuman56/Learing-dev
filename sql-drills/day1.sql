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


/*1. Every listing, every column*/
SELECT * from listings;

/*2. Only the crop and price of every listing*/
SELECT crop, price_per_kg from listings;

/*3. Only tomatoes*/
SELECT * from listings where crop like 'tomato';

/*4. Listings with more than 50 kg. Check: is the 50 kg listing in your results? Should it be?*/
SELECT * from listings where quantity_kg > 50;

/* 5. Tomatoes from Angul. This is your two-key MongoDB filter from Week 21, written in SQL.*/
SELECT * from listings where crop like 'tomato' and village like 'Angul';

/* 6.All listings, cheapest first*/
SELECT * from listings order by price_per_kg;
 
/* 7.The 2 most expensive listings*/
 SELECT * from listings order by price_per_kg desc limit 2;

/* 8. Each village, listed once*/
 SELECT distinct village from listings;

/* 9. find Pipili's listings by typing 'pipili' in lowercase. */
SELECT * from listings where village ilike 'pipili';

