CREATE TABLE auditory
(
date DATE,
user_id VARCHAR(50),
view_adverts INT);

CREATE TABLE A_B
(
experiment_num INT,
experiment_group VARCHAR(50),
user_id VARCHAR(50),
revenue INT);

CREATE TABLE lister
(
user_id INT,
date DATE,
cnt_adverts INT,
age INT,
cnt_contacts INT,
revenue INT);

SELECT*FROM auditory;
SELECT*FROM A_B;
SELECT*FROM lister;
#1 Task
WITH date1 AS
(SELECT date, COUNT(DISTINCT user_id) AS quantity_of_users FROM auditory
GROUP BY date)

SELECT SUM(quantity_of_users) FROM date1;
#2 answer

#2 Task
WiTH date2 AS
(SELECT COUNT(DISTINCT user_id) AS quantity_of_users FROM auditory
GROUP BY date
ORDER BY COUNT(DISTINCT user_id))

SELECT AVG(quantity_of_users) FROM date2;
#3 answer

#3 Task
WiTH users1 AS 
(SELECT DISTINCT user_id FROM auditory
WHERE date='2023-11-02' AND user_id in 
(SELECT DISTINCT user_id FROM auditory
WHERE date='2023-11-01'))

SELECT COUNT(user_id)*1.0/(SELECT COUNT(DISTINCT user_id) FROM auditory
WHERE date='2023-11-01') FROM users1;
#2 answer

#4 Task
#Очевидно, что 1 продукт, обозначенный красной линией, имеет меньший спрос, чем 2 продукт с синей линией, так как пользователи перестали пользоваться 1 продуктом уже на 5 день, а у 2 продукта остаются первые клиенты.

#5 Task
SELECT COUNT(DISTINCT user_id)/(SELECT COUNT(DISTINCT user_id) FROM auditory) FROM auditory
WHERE view_adverts <>0;
#3 answer

#6 Task
SELECT SUM(view_adverts)/COUNT(DISTINCT user_id) FROM auditory;
#4 answer

#7 Task
#4 answer

#8 Task
#Эксперимент №1
#p-value = 0.68
#Вывод: разница статистически не значима.
#Рекомендация: не внедрять изменение, результат случайный.

#Эксперимент №2
#p-value = 0.0011
#Вывод: разница статистически значима.
#Рекомендация: внедрить изменение, оно даёт уверенный эффект.

#Эксперимент №3
#p-value = 0.06
#Вывод: разница не значима, но близка к порогу.
#Рекомендация: провести дополнительный тест с большим количеством пользователей или увеличить длительность эксперимента.

#9 Task
SELECT SUM(revenue)/COUNT(DISTINCT user_id) FROM lister;
#2 answer

#10 Task
SELECT DISTINCT age FROM lister
ORDER BY age;
#2 answer

#11 Task
#3,4 answer

#12 Task
#3 answer

#13 Task
#3 answer

#14 Task
#1,3 answer

#15 Task
#2 answer

#16 Task
#1 answer

#17 Task
#2 answer

#18 Task
#Тестовая группа показала увеличение конверсии примерно на 9.7% по сравнению с контролем. Учитывая огромный размер выборок, разница, скорее всего, статистически значима. Рекомендуется внедрить вариант В как более эффективный.
