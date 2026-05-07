	drop database THUCHANH_SS4;
	CREATE DATABASE THUCHANH_SS4;
	USE THUCHANH_SS4 ;

	CREATE TABLE Student (
		student_id INT AUTO_INCREMENT PRIMARY KEY,
		student_name VARCHAR(100) NOT NULL,
		dob DATE,
		email VARCHAR(100) UNIQUE
	);

	CREATE TABLE Teacher (
		teacher_id INT AUTO_INCREMENT PRIMARY KEY,
		teacher_name VARCHAR(100) NOT NULL,
        dob_teacher date
-- 		email VARCHAR(100) UNIQUE
	);

	CREATE TABLE Course (
		course_id INT AUTO_INCREMENT PRIMARY KEY,
		course_name VARCHAR(100) NOT NULL,
		description_course TEXT
		-- sessions INT
	);
	CREATE TABLE teacher_course(
	teacher_id int ,
	foreign key (teacher_id) references teacher (teacher_id),
	course_id int ,
	foreign key (course_id) references course(course_id)
	);

	CREATE TABLE Enrollment (
		enrollment_id int primary key auto_increment,
		student_id INT,
		course_id INT,
        status_enr enum('act','inact') default 'act',
-- 		enroll_date DATE,
		FOREIGN KEY (student_id) REFERENCES Student(student_id),
		FOREIGN KEY (course_id) REFERENCES Course(course_id)
	);

	CREATE TABLE Score (
		score_id int primary key,
		mid_score DECIMAL(4,2),
		final_score DECIMAL(4,2),
		foreign key(score_id) references Enrollment(enrollment_id),
		CHECK (mid_score BETWEEN 0 AND 10),
		CHECK (final_score BETWEEN 0 AND 10)
	);


insert into Student(student_name,dob)
    value
    ('Phong','2006-03-26'),
    ('Mạnh','2006-01-01'),
    ('Minh','2006-11-27'),
    ('Linh','2006-02-02'),
    ('Tuấn Anh','2006-10-11');
insert into Teacher(teacher_name,dob_teacher)
value
    ('Phong','2006-03-26'),
    ('Mạnh','2006-01-01'),
    ('Minh','2006-11-27'),
    ('Linh','2006-02-02'),
    ('Tuấn Anh','2006-10-11');
insert into Course(course_name)
value
    ('ZBrush'),
    ('Maya'),
    ('Krita'),
    ('Animation'),
    ('Brender');
insert into Enrollment(student_id,course_id)
value (1,1);
insert into Score(score_id,mid_score,final_score)
value (1,10,8.5);


update Student
set email ='jsncankcn@gmail.com'
where student_id =1;

update Course
set description_course ='môn này rất hay nhưng mà quá khó để làm việc'
where course_id=1;

update score
set final_score =9.0
where score_id=1;


select * from Student;
select * from Teacher;
select * from Course;
select * from Enrollment;
select * from Score;
