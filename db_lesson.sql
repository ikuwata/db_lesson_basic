-- Q1
CREATE TABLE departments (
  department_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(20) NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP);

  -- Q2
  ALTER TABLE people ADD department_id INT UNSIGNED AFTER email;

  -- Q3
  INSERT INTO departments (name)
VALUES
('営業'),
('開発'),
('経理'),
('人事'),
('情報システム');

INSERT INTO people (name, email, department_id, age, gender)
VALUES
('レコードいち', 'ichi@beyond-works.co.jp', 1, 20, 1),
('レコードに', 'ni@beyond-works.co.jp', 1, 23, 2),
('レコードさん', 'san@beyond-works.co.jp', 1, 38, 1),
('レコードよん', 'yon@beyond-works.co.jp', 2,40, 2),
('レコードご', 'go@beyond-works.co.jp', 2, 35, 1),
('レコードろく', 'roku@beyond-works.co.jp', 2, 27, 2),
('レコードなな', 'nana@beyond-works.co.jp', 2, 22, 1),
('レコードはち', 'hachi@beyond-works.co.jp', 3, 46, 2),
('レコードきゅう', 'kyu@beyond-works.co.jp', 4, 56, 1),
('レコードじゅう', 'ju@beyond-works.co.jp', 5, 60, 2);

INSERT INTO reports (person_id, content)
VALUES
(10, 'ああああああ日報01'),
(11, 'いいいいいい日報02'),
(12, 'うううううう日報03'),
(13, 'ええええええ日報04'),
(14, 'おおおおおお日報05'),
(15, 'かかかかかか日報06'),
(16, 'きききききき日報07'),
(1, 'くくくくくく日報08'),
(2, 'けけけけけけ日報09'),
(3, 'ここここここ日報10');

-- Q4
UPDATE people SET department_id = 1 WHERE person_id = 1;
UPDATE people SET department_id = 2 WHERE person_id = 2;
UPDATE people SET department_id = 3 WHERE person_id = 3;
UPDATE people SET department_id = 4 WHERE person_id = 4;
UPDATE people SET department_id = 5 WHERE person_id = 6;

-- Q5
SELECT name, age FROM people WHERE gender = 1 ORDER BY age DESC;

-- Q6
-- peopleのテーブルから部署IDが1、作成日時が昇順のレコードに名前/メールアドレス/年齢のカラムを表示させる

-- Q7
SELECT * FROM people WHERE age BETWEEN 20 AND 29 AND gender = 2 OR age BETWEEN 40 AND 49 AND gender = 1;

-- Q8
SELECT * FROM people WHERE department_id = 1 ORDER BY age ASC;

-- Q9
SELECT AVG(age) AS average_age FROM people WHERE gender = 2 AND department_id = 2;

-- Q10
SELECT p.name, d.name, r.content FROM people p JOIN reports r ON p.person_id = r.person_id JOIN departments d USING (department_id);

-- Q11
SELECT p.person_id, p.name, r.content FROM people p LEFT OUTER JOIN reports r USING (person_id) WHERE content IS NULL;