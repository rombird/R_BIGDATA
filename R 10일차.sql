SELECT version(); ## -- 질의어


CREATE DATABASE testdb;
USE testdb;
CREATE TABLE one(
	id varchar(5),
    x int    
);

-- DROP TABLE one;
-- DROP DATABASE testdb;
SELECT * FROM one;
ALTER TABLE one ADD COLUMN z int;
ALTER TABLE one DROP COLUMN z;

INSERT one(id, x) VALUES('A', 1);
INSERT one(id, x) VALUES('B', 2);
INSERT one(id, x) VALUES('C', 3);
INSERT one(id, x) VALUES('D', 4);
INSERT one(id, x) VALUES('E', 5);


UPDATE one SET x = 99 -- 대입연산자 
WHERE id = 'C'; -- 비교연산자
-- '=' 연산자는 위치에 따라서 대입, 비교 연산자로 사용
-- safe mode 해제후 update사용가능(Edit - Preferences - SQL Editor - Safe Update 박스 체크헤제
DELETE FROM one; -- one의 데이터 삭제


-- DML (C : INSERT, R : SELECT (-> GROUPBY, ORDERBY, JOIN, 통계함수) , U : UPDATE, D : DELETE)
-- DDL (CREATE, ALTER, DROP, RENAME)

-- SQL에서는 대소문자 구분 X , ''안에서는 대소문자 구별
SELECT * FROM one WHERE id = 'A';
SELECT * FROM one WHERE id = 'A' OR id = 'B';
SELECT * FROM one WHERE id = 'A' AND x = 2; -- 조회 X (AND는 둘다 충족해야하기때문)

-- BETWEEN a AND b : a이상 b이하
SELECT * FROM one WHERE id BETWEEN 'A' AND 'C';
SELECT * FROM one WHERE x BETWEEN 3 AND 5; 
-- == SELECT * FROM one WHERE x >= 3 AND x <= 5;

-- IN / NOT IN --> OR
SELECT * FROM one WHERE id IN ('A', 'C');
-- SELECT * FROM one WHERE id = 'A' OR id = 'C';
SELECT * FROM one WHERE id NOT IN ('A', 'E');

-- 비교연산자
SELECT * FROM one WHERE x >= 4;
SELECT * FROM one WHERE id >= 'B';

-- ORDER BY
INSERT one (id, x) VALUES ('B', 2);
INSERT one (id, x) VALUES ('C', 3);
INSERT one (id, x) VALUES ('D', 4);
INSERT one (id, x) VALUES ('E', 5);
SELECT * FROM one ORDER BY id; -- id를 기준으로 오름차순(defalut)
SELECT * FROM one ORDER BY id DESC; -- id를 기준으로 내림차순

-- GROUP BY
-- 통계함수 : SUM, MIN, MAX, AVG, 건수
SELECT SUM(x) FROM one;
SELECT MIN(id) FROM one;
SELECT MAX(x) FROM one WHERE id BETWEEN 'A' AND 'C';
SELECT id, COUNT(*) FROM one GROUP BY id; -- id를 기준으로 id별 빈도수
SELECT id, AVG(x) FROM one GROUP BY id;

#####################################
SELECT * FROM one;
SELECT * FROM two;
-- DELETE FROM one; one의 데이터 삭제후 one, two 엑셀파일불러들이기

-- UNION (세로결합)
SELECT * FROM one
UNION
SELECT * FROM two;

-- JOIN
-- INNER JOIN (교집합)
SELECT one.id, x, y FROM one, two WHERE one.id = two.id;
SELECT * FROM one a, two b WHERE a.id = b.id ;

-- LEFT JOIN
SELECT a.id, x, y 
	FROM one a
	LEFT JOIN two b
    ON a.id = b.id;
-- 비어있는 곳은 NULL == R에서 NA와 같음

-- RIGHT JOIN
SELECT b.id, x, y -- right join으로 two 데이터 기준이니까 b.id로 지정
	FROM one a 
	RIGHT JOIN two b  
    ON a.id = b.id;




