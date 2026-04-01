CREATE TABLE users(
id SERIAL PRIMARY KEY,
name VARCHAR(15) UNIQUE NOT NULL,
color VARCHAR(15)
);

CREATE TABLE visited_countries(
id SERIAL PRIMARY KEY,
country_code CHAR(2) NOT NULL,
user_id INTEGER REFERENCES users(id)
);

CREATE TABLE countries(
    id SERIAL PRIMARY KEY,
    country_code CHAR(2) NOT NULL,
    country_name VARCHAR(100) NOT NULL
);

-- Note: To import the '009 countries.csv' file into pgAdmin:
-- 1. Right-click on the 'countries' table.
-- 2. Select 'Import/Export Data...'.
-- 3. Set the toggle to 'Import'.
-- 4. Select '009 countries.csv' as the source file.
-- 5. Under the 'Options' tab, set 'Header' to 'Yes' and 'Delimiter' to ','.
