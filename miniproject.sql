create database elearning;
use elearning;
CREATE TABLE Student(
student_id int primary key auto_increment,
student_name varchar(255) not null,
dod date not null,
email varchar(255) unique);

 create table Teacher(
 teacher_id int primary key auto_increment,
 teacher_name varchar(255) not null,
email varchar(255) unique);

create table Course(
course_id int primary key auto_increment,
courrse_name varchar(255) not null,
teacher_id int,
foreign key (teacher_id) references Teacher(teacher_id),
course_description text ,
course_session int check(course_session >= 1)
 );


create table Enrollment(
enrollment_id int primary key auto_increment,
student_id int not null,
course_id int not null,
enrollment_date date default(curdate()),
unique(student_id, course_id),
foreign key (student_id) REFERENCES student(student_id),
foreign key (course_id) REFERENCES course(course_id)
);
create table Score(
score_id int primary key auto_increment,
student_id int not null,
course_id int not null,
mid_score decimal(4,2) check(mid_score >= 0 and mid_score <= 10),
final_score decimal(4,2) check(final_score >= 0 and final_score <= 10),
foreign key (student_id) REFERENCES student(student_id),
foreign key (course_id) REFERENCES course(course_id),
unique(student_id, course_id)
 );
 
INSERT INTO Student(student_name, dod, email) VALUES
('Nguyen Van A', '2000-01-15', 'vana@gmail.com'),
('Tran Thi B', '1999-05-20', 'thib@gmail.com'),
('Le Van C', '2001-03-10', 'vanc@gmail.com'),
('Pham Thi D', '2000-07-25', 'thid@gmail.com'),
('Hoang Van E', '1998-12-30', 'vane@gmail.com');

INSERT INTO Teacher(teacher_name, email) VALUES
('Nguyen Van G', 'gnguyen@gmail.com'),
('Tran Thi H', 'htran@gmail.com'),
('Le Van I', 'ile@gmail.com'),
('Pham Thi K', 'kpham@gmail.com'),
('Hoang Van L', 'lhoang@gmail.com');

INSERT INTO Course(courrse_name, teacher_id, course_description, course_session) VALUES
('Toan Cao Cap', 1, 'Khóa học Toán nâng cao cho sinh viên kỹ thuật', 1),
('Lập Trình C', 2, 'Khóa học lập trình cơ bản với C', 2),
('Cơ Sở Dữ Liệu', 3, 'Học cách thiết kế và truy vấn cơ sở dữ liệu', 1),
('Mạng Máy Tính', 4, 'Khóa học về mạng và truyền thông dữ liệu', 1),
('Triết Học', 5, 'Khóa học giới thiệu triết học phương Tây', 1);

INSERT INTO Enrollment(student_id, course_id) VALUES
(1, 1),
(1, 2),
(2, 2),
(3, 3),
(4, 4),
(5, 5);

INSERT INTO Score(student_id, course_id, mid_score, final_score) VALUES
(1, 1, 8.5, 9.0),
(1, 2, 7.0, 8.0),
(2, 2, 6.5, 7.5),
(3, 3, 9.0, 8.5),
(4, 4, 7.5, 8.0),
(5, 5, 8.0, 8.5);

UPDATE Student
SET email = 'vananew@gmail.com'
WHERE student_id = 1;

UPDATE Score
SET final_score = 9.5
WHERE student_id = 1 AND course_id = 1;

DELETE FROM Enrollment
WHERE enrollment_id = 6; 

DELETE FROM Score
WHERE student_id = 5 AND course_id = 5;

SELECT * FROM Student;

SELECT * FROM Teacher;

SELECT * FROM Course;

SELECT * FROM Enrollment;

SELECT * FROM Score;