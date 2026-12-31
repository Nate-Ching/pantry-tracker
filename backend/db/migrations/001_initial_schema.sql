-- Tables are ordered so each one only references tables above it.

-- 1. A group of people sharing one pantry
CREATE TABLE households (
    home_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    display_name VARCHAR(50) NOT NULL,
    time_created TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- 2. A person who can log in
CREATE TABLE users (
    user_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    display_name VARCHAR(50) NOT NULL,
    user_email TEXT NOT NULL UNIQUE,
    password_hash TEXT NOT NULL,
    home_id INT REFERENCES households(home_id),
    time_created TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP

);

-- Generic foods, like "milk". Place this ABOVE products.
CREATE TABLE ingredients (
    ingredient_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    ingredient_name VARCHAR(50) UNIQUE NOT NULL
);

-- 3. Facts shared by every carton of the same product
CREATE TABLE products (
    product_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    product_name VARCHAR(75) NOT NULL,
    brand VARCHAR(50),
    calories_per_serving INT NULL CHECK(calories_per_serving >= 0),
    barcode TEXT UNIQUE NULL,
    time_created TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ingredient_id INT REFERENCES ingredients(ingredient_id)
);

-- 4. One physical item in a household's pantry
CREATE TABLE pantry_items (
    item_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    product_id INT NOT NULL REFERENCES products(product_id),
    home_id INT NOT NULL REFERENCES households(home_id),
    added_by INT REFERENCES users(user_id),
    quantity NUMERIC NOT NULL CHECK (quantity > 0),
    unit TEXT NOT NULL CHECK (unit IN ('g', 'ml', 'count')),
    expiration_date DATE,
    time_added TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- 5. A recipe, without its ingredient list
CREATE TABLE recipes (
    recipe_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title TEXT NOT NULL,
    instructions TEXT NOT NULL,
    servings INT NOT NULL CHECK (servings > 0),
    time_created TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- 6. One row per ingredient in a recipe
CREATE TABLE recipe_ingredients (
    recipe_id INT NOT NULL REFERENCES recipes(recipe_id),
    ingredient_id INT NOT NULL REFERENCES ingredients(ingredient_id),
    quantity NUMERIC NOT NULL CHECK (quantity > 0),
    unit TEXT NOT NULL CHECK (unit IN ('g', 'ml', 'count')),
    PRIMARY KEY (recipe_id, ingredient_id)
);