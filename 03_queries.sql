SELECT t.title_name AS name, t.title_type, t.production_country, t.age_rating, t.title_status AS status, t.has_trailer AS trailer
FROM Title t
JOIN Title_genre tg ON t.id=tg.title_id
JOIN Genre g ON g.id=tg.genre_id
WHERE g.name='Horror' AND t.title_release_year=2025
ORDER BY t.title_name ASC;

SELECT p.name, p.surname, t.title_name, tp.character_name
FROM Title t 
JOIN Title_person tp ON t.id=tp.title_id
JOIN Person p ON p.id=tp.person_id
WHERE t.title_type ='movie'
ORDER BY t.title_name ASC;

SELECT t.title_name AS name, t.title_type, STRING_AGG(g.name, ', ') AS genres, t.production_country,t.age_rating, t.title_status AS status, t.has_trailer AS trailer
FROM Title t
JOIN Title_genre tg ON tg.title_id = t.id
JOIN Genre g ON g.id=tg.genre_id
WHERE t.title_release_year=2025
GROUP BY t.id, t.title_name, t.title_type, t.production_country,t.age_rating, t.title_status, t.has_trailer 
ORDER BY t.title_name ASC;

SELECT t.title_name AS name, t.title_type, STRING_AGG(g.name, ', ') AS genres, t.production_country,t.age_rating, t.title_status AS status, t.has_trailer AS trailer
FROM Title t
JOIN Title_genre tg ON t.id=tg.title_id
JOIN Genre g ON g.id = tg.genre_id
WHERE t.age_rating = '18'
GROUP BY t.id, t.title_name, t.title_type, t.production_country,t.age_rating, t.title_status, t.has_trailer 
ORDER BY t.title_name ASC;

SELECT e.episode_title, e.episode_number, e.duration_in_minutes, t.title_name AS series_name, s.season_number
FROM Episode e
JOIN Season s ON e.season_id=s.id
JOIN Title t ON s.title_id=t.id
WHERE e.duration_in_minutes >60
ORDER BY e.episode_title ASC;

SELECT t.title_name AS name, t.title_type, STRING_AGG(g.name, ', ') AS genres, t.production_country,t.age_rating, t.title_status AS status
FROM Title t
JOIN Title_genre tg ON t.id=tg.title_id
JOIN Genre g ON g.id = tg.genre_id
WHERE t.has_trailer=true
GROUP BY t.id, t.title_name, t.title_type, t.production_country,t.age_rating, t.title_status, t.has_trailer 
ORDER BY t.title_name ASC;

SELECT p.name, p.surname, p.origin_country, p.birth_date, p.is_active
FROM Person p
WHERE p.birth_date < DATE '1985-01-01'
ORDER BY p.name Asc;
 
SELECT p.name, p.surname, p.origin_country, p.birth_date
FROM Person p
WHERE p.is_active = true
ORDER BY p.name Asc;

SELECT a.name, a.surname, a.birth_date, a.city, a.email, a.country
FROM App_user a
WHERE a.city='Split'
ORDER BY a.name ASC;

SELECT a.name, a.surname, a.birth_date, a.city, a.email, a.country
FROM App_user a
WHERE a.email LIKE'%@gmail.com'
ORDER BY a.name ASC;

SELECT a.name, a.surname, a.birth_date, a.city, a.email, a.country
FROM App_user a
WHERE a.birth_date> CURRENT_DATE- INTERVAL '25 years'
ORDER BY a.name ASC;

-- Ispis svih planova pretplate skupljih od 12 €.


SELECT s.id, s.start_date, s.end_date, s.total_amount, p.subscription_plan,a.name, a.surname, a.email, s.subscription_status
FROM App_user a
JOIN Subscription s ON s.app_user_id=a.id
JOIN Plan p ON s.plan_id=p.id
WHERE p.subscription_plan = 'premium'
ORDER BY a.name ASC;
 
SELECT s.id, s.start_date, s.end_date, s.total_amount, p.subscription_plan,a.name, a.surname, a.email
FROM App_user a
JOIN Subscription s ON s.app_user_id=a.id
JOIN Plan p ON s.plan_id=p.id
WHERE s.subscription_status = 'active'
ORDER BY a.name ASC;

SELECT e.name, e.surname, e.birth_date, e.employee_role, e.phone_number
FROM Employee e
WHERE e.has_nda_training = true
ORDER BY e.name ASC;

SELECT t.title_name AS name, t.title_type, STRING_AGG(g.name, ', ') AS genres, t.age_rating, t.title_status AS status, t.has_trailer AS trailer
FROM Title t 
JOIN Title_genre tg ON t.id=tg.title_id
JOIN Genre g ON g.id = tg.genre_id
WHERE t.production_country= 'Croatia'
GROUP BY t.id, t.title_name, t.title_type,t.age_rating, t.title_status, t.has_trailer 
ORDER BY t.title_name ASC;

SELECT t.title_name, COUNT(e.id) AS number_of_episodes
FROM Title t
JOIN Season s ON t.id=s.title_id
JOIN Episode e ON e.season_id=s.id
GROUP BY t.id, t.title_name
ORDER BY t.title_name ASC;