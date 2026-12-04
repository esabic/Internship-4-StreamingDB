DROP TABLE IF EXISTS employee, title_order, user_order, review, subscription, plan, app_user, title_person, person, episode, season, title_genre, genre, title CASCADE;
DROP TYPE IF EXISTS title_type, age_rating, title_status, role_type, employee_role, subscription_plan, screen_quality, subscription_status, order_type CASCADE;
CREATE EXTENSION IF NOT EXISTS btree_gist;

CREATE TYPE TITLE_TYPE AS ENUM(
	'series',
	'movie'
);

CREATE TYPE AGE_RATING AS ENUM(
	'U',
	'12',
	'15',
	'18'
);

CREATE TYPE TITLE_STATUS AS ENUM(
	'announced',
	'available',
	'removed'
);

CREATE TYPE ROLE_TYPE AS ENUM(
	'lead',
	'supporting',
	'guest'
);

CREATE TYPE EMPLOYEE_ROLE AS ENUM(
	'editor',
	'moderator',
	'support',
	'administrator'
);

CREATE TYPE SUBSCRIPTION_PLAN AS ENUM(
	'basic',
	'standard',
	'premium',
	'student',
	'family',
	'family_plus',
	'premium_plus',
	'ultimate',
	'business'
);

CREATE TYPE SCREEN_QUALITY AS ENUM(
	'SD',
	'HD',
	'UHD'
);

CREATE TYPE SUBSCRIPTION_STATUS AS ENUM(
	'active',
	'cancelled',
	'expired'
);

CREATE TYPE ORDER_TYPE AS ENUM(
	'rental',
	'purchase'
);

CREATE TABLE Title(
	id SERIAL PRIMARY KEY,
	title_type TITLE_TYPE NOT NULL,
	title_name VARCHAR(100) NOT NULL,
	title_release_year INT NOT NULL,
	production_country VARCHAR(50) NOT NULL,
	age_rating AGE_RATING NOT NULL,
	title_status TITLE_STATUS NOT NULL,
	has_trailer BOOL NOT NULL
);

CREATE TABLE Genre(
	id SERIAL PRIMARY KEY,
	name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Title_genre(
	title_id INT NOT NULL REFERENCES Title(id),
	genre_id INT NOT NULL REFERENCES Genre(id),
	PRIMARY KEY (title_id, genre_id)
);

CREATE TABLE Season(
	id SERIAL PRIMARY KEY,
	season_number INT NOT NULL CHECK(season_number>0),
	season_release_year INT NOT NULL,
	title_id INT NOT NULL REFERENCES Title(id),
	UNIQUE(title_id, season_number)
);

CREATE TABLE Episode(
	id SERIAL PRIMARY KEY,
	episode_title VARCHAR(100) NOT NULL,
	episode_number INT NOT NULL CHECK(episode_number > 0),
	duration_in_minutes INT NOT NULL CHECK(duration_in_minutes>0),
	season_id INT NOT NULL REFERENCES Season(id),
	UNIQUE(season_id, episode_number)
	
);

CREATE TABLE Person(
	id SERIAL PRIMARY KEY,
	name VARCHAR(50) NOT NULL,
	surname VARCHAR(50) NOT NULL,
	origin_country VARCHAR(50) NOT NULL,
	birth_date DATE NOT NULL,
	is_active BOOL NOT NULL
);

CREATE TABLE Title_person(
	id SERIAL PRIMARY KEY,
	title_id INT NOT NULL REFERENCES Title(id),
	person_id INT NOT NULL REFERENCES Person(id),
	character_name VARCHAR(100) NOT NULL,
	role_type ROLE_TYPE NOT NULL,
	UNIQUE (person_id,title_id ,character_name )
);

CREATE TABLE App_user(
	id SERIAL PRIMARY KEY,
	name VARCHAR(50) NOT NULL,
	surname VARCHAR(50) NOT NULL,
	birth_date DATE NOT NULL CHECK(birth_date <= DATE '2010-12-02'),
	city VARCHAR(50) NOT NULL,
	email VARCHAR(100) NOT NULL UNIQUE,
	country VARCHAR(50) NOT NULL
	
);

CREATE TABLE Plan(
	id SERIAL PRIMARY KEY,
	subscription_plan SUBSCRIPTION_PLAN NOT NULL UNIQUE,
	price DECIMAL(10,2) NOT NULL CHECK(price >0),
	screen_number INT NOT NULL CHECK(screen_number BETWEEN 1 AND 10),
	screen_quality SCREEN_QUALITY NOT NULL,
	description TEXT NOT NULL
);

CREATE TABLE Subscription(
	id SERIAL PRIMARY KEY,
	app_user_id INT NOT NULL REFERENCES App_user(id),
	plan_id INT NOT NULL REFERENCES Plan(id),
	start_date DATE NOT NULL,
	end_date DATE NOT NULL,
	subscription_status SUBSCRIPTION_STATUS NOT NULL,
	total_amount DECIMAL(10,2) NOT NULL CHECK (total_amount>0),
	CHECK(end_date>=start_date),
	EXCLUDE USING gist(
		app_user_id WITH =,
		daterange(start_date, end_date, '[]') WITH &&
	)
);

CREATE TABLE Review(
	title_id INT NOT NULL REFERENCES Title(id),
	app_user_id INT NOT NULL REFERENCES App_user(id),
	rating INT NOT NULL CHECK (rating BETWEEN 1 AND 10),
	review_date DATE NOT NULL,
	comment TEXT,
	PRIMARY KEY(title_id, app_user_id)
);

CREATE TABLE User_order(
	id SERIAL PRIMARY KEY,
	app_user_id INT NOT NULL REFERENCES App_user(id),
	order_date TIMESTAMP NOT NULL,
	total_amount DECIMAL(10,2) NOT NULL CHECK (total_amount>0)
);

CREATE TABLE Title_order(
	id SERIAL PRIMARY KEY,
	user_order_id INT NOT NULL REFERENCES User_order(id),
	title_id INT NOT NULL REFERENCES Title(id),
	order_type ORDER_TYPE NOT NULL,
	price DECIMAL(10,2) NOT NULL CHECK (price>0),
	amount INT NOT NULL CHECK (amount >0)
);

CREATE TABLE Employee(
	id SERIAL PRIMARY KEY,
	name VARCHAR(50) NOT NULL,
	surname VARCHAR(50) NOT NULL,
	birth_date DATE NOT NULL,
	employee_role EMPLOYEE_ROLE NOT NULL,
	phone_number VARCHAR(20) NOT NULL,
	has_nda_training BOOL NOT NULL,
	CHECK(NOT(employee_role ='moderator' AND birth_date > DATE '2008-12-02'))
);

