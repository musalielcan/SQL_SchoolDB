-- TASK --
--SchoolDB database-ni yaradin. 
CREATE DATABASE SchoolDB 
USE SchoolDB 

--Students cedveli olacag columnlari bunlardir(Id,FullName,Age,Email,Score). 
--ID özü auto incrementdir,FUllname null ola bilmez maksiumum 100 simvoldan ibaret ola biler,
--Age 6 ve 20 yash araliginda ola biler,Email unikal olmalidir,Score un default deyer 0dir 0 ve 100 araliginda deyer ala biler.
CREATE TABLE Students(
Id INT PRIMARY KEY IDENTITY,
FullName NVARCHAR(100) NOT NULL,
Age INT,
Email VARCHAR(100) UNIQUE,
Score INT DEFAULT 0,
CHECK(Age>=6 AND Age<=20),
CHECK(Score>=0 AND Score<=100)
)
SELECT*FROM Students

--1.Students cədvəlinə 5 tələbə əlavə edin
INSERT INTO Students 
VALUES
('Elcan Musali',17,'elcanmusali55@gmail.com',70),
('Eyyub Yaqubov',15,'yaqubov@gmail.com',86),
('Gullu Piriyeva',9,'gullu123@gmail.com',50),
('Qurban Qurbanov',12,'qurbanqurbanov@gmail.com',40),
('Aygun Memmedova',7,'memmedovaaygun@gmail.com',65)
SELECT*FROM Students

--2.Students cədvəlinə yeni sütun əlavə edin
ALTER TABLE Students
ADD Course INT
SELECT*FROM Students

--3.Id-si 2 olan tələbənin Email-ni yeniləyin
UPDATE Students
SET Email = 'eyyub33@example.com'
WHERE Id = 2
SELECT*FROM Students

--4. Yaş 10-dan kiçik olan tələbələri silin
DELETE FROM Students
WHERE(Age<10)
SELECT*FROM Students

--5.Score üçün yeni şərt əlavə edin(score yalniz 5 e bolunen edeler olmalidir)
ALTER TABLE Students
ADD CONSTRAINT SchoolDB_Students_Score
CHECK (Score % 5 = 0)

--6.“TopStudents” adlı cədvəl yaradin ID,FullName,Score olsun  
--(Students cədvəlindən Score > 90 olanları TopStudents-ə insert edin)--- dememisem arasdira bilersiniz....
CREATE TABLE TopStudents(
Id INT PRIMARY KEY IDENTITY,
FullName NVARCHAR(100) NOT NULL,
Score INT DEFAULT 0
)

INSERT INTO TopStudents
SELECT FullName,Score from Students
WHERE(Score > 90)

SELECT*FROM TopStudents






