--                                ONLINE LEARNING MANAGEMENT SYSTEM
-- This project implements a Learning Management System (LMS) database to manage online courses, students, instructors,
-- modules, quizzes, and certificates. It supports tracking of student progress and issuing certificates upon course completion.

-- Key Features:
-- Students & Instructors Management: Stores student and instructor details.
-- Courses & Modules: Defines courses with multiple modules and prerequisites.
-- Enrollments & Progress Tracking: Tracks which students are enrolled in which courses and their module completion status.
-- Quizzes & Attempts: Manages quizzes per module and records student quiz scores.
-- Certificates: Automatically issues certificates to students who complete all modules and pass quizzes.
-- Analytics: Provides queries for module ordering, completion rates, average quiz scores, and student progress.
-- Stored Procedures & Functions:
		-- issueCertificates() – Automatically generates certificates for eligible students.
		-- getStudentProgress() – Calculates a student’s overall progress in a course.



# Database Creation
CREATE DATABASE lms_db;
USE lms_db;

#Students Table
CREATE TABLE students (
  studentId VARCHAR(4) PRIMARY KEY,
  studentName VARCHAR(20) NOT NULL,
  emailId VARCHAR(30) NOT NULL,
  signUpDate DATE
);

#Instructors Table
CREATE TABLE instructors (
  instructorId VARCHAR(4) PRIMARY KEY,
  instructorName VARCHAR(20),
  department VARCHAR(20)
);

#Courses Table
CREATE TABLE courses (
  courseId VARCHAR(2) PRIMARY KEY,
  courseName VARCHAR(20),
  courseDescription VARCHAR(50),
  instructorId VARCHAR(4),
  FOREIGN KEY (instructorId) REFERENCES instructors(instructorId)
);

 #Modules Table
CREATE TABLE modules (
  moduleId INT,
  courseId VARCHAR(2),
  title VARCHAR(40),
  orderNumber INT,
  preRequisiteModuleId  INT,
  PRIMARY KEY(moduleId,courseId),
  FOREIGN KEY (courseId) REFERENCES courses(courseId),
  FOREIGN KEY(preRequisiteModuleId) REFERENCES modules(moduleId)
);


#Enrollments Table
CREATE TABLE enrollments (
  enrollmentId INT PRIMARY KEY,
  studentId VARCHAR(4),
  courseId VARCHAR(2),
  enrollmentDate DATE,
  FOREIGN KEY (studentId) REFERENCES students(studentId),
  FOREIGN KEY (courseId) REFERENCES courses(courseId)
);

# ModuleProgress Table
CREATE TABLE moduleprogress (
  progressId VARCHAR(3) PRIMARY KEY,
  studentId VARCHAR(4),
  courseId VARCHAR(2),
  moduleId INT,
  completedStatus VARCHAR(15),
  completionDate DATE,
  FOREIGN KEY (studentId) REFERENCES students(studentId),
  FOREIGN KEY (courseId) REFERENCES courses(courseId),
  FOREIGN KEY (moduleId) REFERENCES modules(moduleId)
);


#Quiz Table
CREATE TABLE quiz (
  quizId VARCHAR(3) PRIMARY KEY,
  courseId VARCHAR(2),
  moduleId INT,
  title VARCHAR(40),
  FOREIGN KEY(courseId) REFERENCES courses(courseId),
  FOREIGN KEY (moduleId) REFERENCES modules(moduleId)
);

#Questions Table
CREATE TABLE questions (
  questionId INT,
  quizId VARCHAR(3),
  questionText VARCHAR(150),
  correctAnswer VARCHAR(80),
  PRIMARY KEY (questionId,quizId),
  FOREIGN KEY (quizId) REFERENCES quiz(quizId)
);

#QuizAttempts Table
CREATE TABLE quizattempts (
  attemptId INT PRIMARY KEY,
  quizId VARCHAR(3),
  studentId VARCHAR(4),
  attemptDate DATE,
  score INT,
  FOREIGN KEY (quizId) REFERENCES quiz(quizId),
  FOREIGN KEY (studentId) REFERENCES students(studentId)
);

# Certificates Table
CREATE TABLE certificates (
  certificateId INT  PRIMARY KEY,
  studentId VARCHAR(4),
  courseId VARCHAR(4),
  issueDate DATE,
  FOREIGN KEY (studentId) REFERENCES students(studentId),
  FOREIGN KEY (courseId) REFERENCES courses(courseId)
);

# Inserting data to each tables
INSERT INTO students VALUES
('S101','Anagha','anagha@gmail.com','2025-02-10'),
('S102','Meenakshi','meenakshi@gmail.com','2025-05-15'),
('S103','Sourav','sourav@outlook.com','2025-03-18'),
('S104','Akshay','akshay@outlook.com','2025-04-12'),
('S105','Rahul','rahul24@gmail.com','2025-08-14'),
('S106','Bini','bini@outlook.com','2025-06-20'),
('S107','Amrutha','amrutha@gmail.com','2025-02-10'),
('S108','Afsal','afsalahmed@gmail.com','2025-07-10')
;

SELECT * FROM students;

INSERT INTO instructors VALUES
('I101','Roshan','Computer Science'),
('I102','Andrews','Mathematics'),
('I103','Arjun','Computer Science'),
('I104','Annfina','Microbiology'),
('I105','Sruthy','Mathematics')
;

SELECT * FROM instructors;

INSERT INTO courses VALUES
('C1','Data Science',' Learn Data Analysis,Data visualization and ML','I103'),
('C2','Statistics',' Fundamentals of statistics','I102'),
('C3','Trignometry',' Learn Trignometric functions','I105'),
('C4','Python','Introduction to Python programming','I101'),
('C5','Basic Microbiology','Introduction to Microbiology','I105')
;

SELECT * FROM courses;

INSERT INTO modules VALUES
(1,'C1','Data Analysis',1,NULL),
(2,'C1','Data Visualization',2,1),
(3,'C1','Machine Learning',3,2),
(1,'C2','Descriptive statistics',1,NULL),
(2,'C2','Probability Theory',2,1),
(3,'C2','Distributions',3,2),
(1,'C3','Introduction to Trignometry',1,NULL),
(2,'C3','Trignometric Functions',2,1),
(3,'C3','Inverse Trignometric Functions',3,2),
(1,'C4','Variables,Data types & Operators',1,NULL),
(2,'C4','Data Structures',2,1),
(3,'C4','OOPs & File Handling',3,2),
(1,'C5','Overview',1,NULL),
(2,'C5','Microbial structure',2,1),
(3,'C5','Microbial metabolism',3,2)
;

SELECT * FROM modules;

INSERT INTO enrollments VALUES
(1001,'S102','C3','2025-05-25'),
(1002,'S101','C1','2025-03-08'),
(1003,'S103','C4','2025-03-30'),
(1004,'S102','C2','2025-07-18'),
(1005,'S104','C5','2025-06-10'),
(1006,'S105','C5','2025-08-15'),
(1007,'S108','C3','2025-07-12'),
(1008,'S106','C1','2025-06-22'),
(1009,'S106','C4','2025-08-22'),
(1010,'S107','C5','2025-03-15')
;

SELECT * FROM enrollments;

INSERT INTO moduleprogress VALUES
('P1','S105','C5',1,'Completed','2025-08-30'),
('P2','S105','C5',2,'Completed','2025-09-15'),
('P3','S105','C5',3,'Ongoing',NULL),
('P4','S102','C2',1,'Dropped',NULL),
('P5','S104','C5',1,'Completed','2025-07-02'),
('P6','S104','C5',2,'Ongoing',NULL),
('P7','S101','C1',1,'Completed','2025-03-28'),
('P8','S101','C1',2,'Completed','2025-04-17'),
('P9','S101','C1',3,'Completed','2025-05-10'),
('P10','S103','C4',1,'Completed','2025-04-10'),
('P11','S103','C4',2,'Completed','2025-05-10'),
('P12','S103','C4',3,'Completed','2025-06-10'),
('P13','S106','C1',1,'Dropped',NULL),
('P14','S106','C4',1,'Completed','2025-09-02'),
('P15','S106','C4',2,'Ongoing',NULL),
('P16','S107','C5',1,'Completed','2025-04-15'),
('P17','S107','C5',2,'Dropped',NULL),
('P18','S102','C2',1,'Completed','2025-08-15'),
('P19','S102','C2',2,'Completed','2025-09-02'),
('P20','S102','C2',3,'Completed','2025-09-30')
;

SELECT * FROM moduleprogress;

INSERT INTO quiz VALUES
('Q1','C1',1,'Data Analysis Quiz'),
('Q2','C1',2,'Data Visualization Quiz'),
('Q3','C1',3,'Machine Learning Quiz'),
('Q4','C2',1,'Descriptive statistics Quiz'),
('Q5','C2',2,'Probability Theory Quiz'),
('Q6','C2',3,'Distributions Quiz'),
('Q7','C3',1,'Trignometry Introduction Quiz'),
('Q8','C3',2,'Trignometric functions Quiz'),
('Q9','C3',3,'Inverse Trignometric functions Quiz'),
('Q10','C4',1,'Python Introduction Quiz'),
('Q11','C4',2,'Data Structures Quiz'),
('Q12','C4',3,'OOPs & File Handling Quiz'),
('Q13','C5',1,'Microbiology Introduction Quiz'),
('Q14','C5',2,'Microbial Structure Quiz'),
('Q15','C5',3,'Microbial Metabolism Quiz')
;
SELECT * FROM quiz;

INSERT INTO questions VALUES
(1, 'Q1', 'What is the first step in data analysis?', 'Data collection'),
(2, 'Q1', 'Which library in Python is most used for data analysis?', 'Pandas'),
(1, 'Q2', 'Which library is used for creating static plots in Python?', 'Matplotlib'),
(2, 'Q2', 'What type of chart best shows proportions?', 'Pie chart'),
(1, 'Q3', 'What is supervised learning?', 'Learning with labeled data'),
(2, 'Q3', 'Which algorithm is used for classification problems?', 'Decision Tree'),
(1, 'Q4', 'What is the measure of central tendency?', 'Mean'),
(2, 'Q4', 'Which statistic shows data spread?', 'Standard Deviation'),
(1, 'Q5', 'What is the probability of a certain event?', '1'),
(2, 'Q5', 'What is the sum of probabilities of all outcomes in a sample space?', '1'),
(1, 'Q6', 'What shape does a normal distribution have?', 'Bell shape'),
(2, 'Q6', 'Which parameter controls the spread of a normal distribution?', 'Standard deviation'),
(1, 'Q7', 'What is sin(0)?', '0'),
(2, 'Q7', 'What is the hypotenuse in a right triangle?', 'The side opposite the right angle'),
(1, 'Q8', 'tan(45°) equals to?', '1'),
(2, 'Q8', 'cos(90°) equals to?', '0'),
(1, 'Q9', 'What is sin⁻¹(1)?', '90°'),
(2, 'Q9', 'What is the range of cos⁻¹(x)?', '0 to π'),
(1, 'Q10', 'Who developed Python?', 'Guido van Rossum'),
(2, 'Q10', 'What keyword is used to define a function in Python?', 'def'),
(1, 'Q11', 'Which data structure uses LIFO order?', 'Stack'),
(2, 'Q11', 'Which data structure uses FIFO order?', 'Queue'),
(1, 'Q12', 'Which OOP principle allows multiple forms of a method?', 'Polymorphism'),
(2, 'Q12', 'Which function is used to open a file in Python?', 'open()'),
(1, 'Q13', 'Who discovered microorganisms?', 'Antonie van Leeuwenhoek'),
(2, 'Q13', 'What is microbiology?', 'Study of microorganisms'),
(1, 'Q14', 'What is the outermost layer of bacterial cells?', 'Cell wall'),
(2, 'Q14', 'Which structure controls what enters and leaves the cell?', 'Cell membrane'),
(1, 'Q15', 'What process converts glucose into energy?', 'Cellular respiration'),
(2, 'Q15', 'What are enzymes?', 'Biological catalysts')
;

SELECT * FROM questions;

INSERT INTO quizattempts VALUES
(1,'Q1','S101','2025-03-28',10),
(2,'Q2','S101','2025-04-17',10),
(3,'Q3','S101','2025-05-10',10),
(4,'Q13','S105','2025-09-02',5),
(5,'Q14','S105','2025-09-20',5),
(6,'Q13','S104','2025-07-05',10),
(7,'Q10','S106','2025-09-10',0),
(8,'Q10','S103','2025-04-15',10),
(9,'Q11','S103','2025-05-15',5),
(10,'Q12','S103','2025-06-20',10),
(11,'Q13','S107','2025-04-18',0),
(12,'Q4','S102','2025-08-20',5),
(13,'Q5','S102','2025-09-08',5),
(14,'Q6','S102','2025-10-02',5)
;

SELECT * FROM quizattempts;


#1. Ordering of modules
SELECT * FROM modules 
ORDER BY CAST(SUBSTRING(courseId,2) AS UNSIGNED),orderNumber; -- extract numerical values from the record and order according to it

#2.  Module completion rate for each course
SELECT c.courseName,mp.moduleId,m.title,count(mp.progressId) 'Total Students',
SUM(CASE WHEN mp.completedStatus='Completed' THEN 1 ELSE 0 END) 'Completed Students',  -- to count no. of students who have completed a module
ROUND(sum(CASE WHEN mp.completedStatus='Completed' THEN 1 ELSE 0 END)/count(mp.progressId)*100,1) 'Completion Rate' -- finding completion rate
FROM moduleprogress mp
JOIN modules m ON mp.moduleId = m.moduleId AND mp.courseId=m.courseId
JOIN courses c ON m.courseId = c.courseId
GROUP BY c.courseName,m.title
ORDER BY c.courseName,m.moduleId;

#3. Average Quiz Score per quiz

SELECT q.quizId,title,ROUND(AVG(score),2) 'Average score'
FROM quizattempts qa
JOIN quiz q
ON qa.quizId = q.quizId
GROUP BY q.quizId,q.title
ORDER BY CAST(SUBSTRING(q.quizId,2) AS UNSIGNED) ASC; -- to extract the numeric part and sort

#4. Average Quiz Score per course
SELECT c.courseId,c.courseName,ROUND(AVG(score),2) 'Average score'
FROM courses c
LEFT JOIN quiz q
ON q.courseId = c.courseId
LEFT JOIN quizattempts qa
ON qa.quizId = q.quizId
GROUP BY c.courseId,c.courseName
ORDER BY CAST(SUBSTRING(q.courseId,2) AS UNSIGNED) ASC;

#5. Average Quiz score per module
SELECT c.courseId,c.courseName,m.moduleId,m.title,ROUND(AVG(score),2) 'Average Module Score'
FROM modules m
LEFT JOIN courses c 
ON m.courseId = c.courseId
LEFT JOIN quiz q
ON m.moduleId = q.moduleId
LEFT JOIN quizattempts qa
ON q.quizId = qa.quizId
GROUP BY m.moduleId,m.title
ORDER BY CAST(SUBSTRING(m.courseId,2) AS UNSIGNED) ASC,m.moduleId;

#6. Students who enrolled but did not finish the course
SELECT s.studentId,studentName,c.courseId,courseName,mp.moduleId,mp.completedStatus 'Status'
FROM students s
JOIN enrollments e
ON e.studentId = s.studentId
JOIN courses c
ON e.courseId = c.courseId
JOIN moduleprogress mp
ON c.courseId = mp.courseId AND e.studentId = mp.studentId 
WHERE mp.completedStatus NOT IN('Completed')
ORDER BY CAST(SUBSTRING(s.studentId,2) AS UNSIGNED) ASC;

#7.  Joins across students, courses, modules, quizzes.
#Shows all students, their enrolled courses, all modules in the course, and the corresponding quizzes.
SELECT s.studentId,s.studentName,e.courseId,c.courseName,m.moduleId,m.title 'moduleTitle',q.quizId,q.title 'QuizTitle'
FROM students s
JOIN enrollments e 
ON s.studentId = e.studentId
JOIN courses c 
ON e.courseId = c.courseId
JOIN modules m 
ON m.courseId = c.courseId
LEFT JOIN quiz q 
ON q.moduleId = m.moduleId AND q.courseId = c.courseId
ORDER BY s.studentId, e.courseId, m.moduleId, q.quizId;


# 8. Procedure to issue certificate when student completes all modules with passing score.

# Here each modules have 2 questions with total of 10 marks
# There is 3 modules in each course.
# So the total score of a course will be 30 and passing score is >= 5 in each module

DELIMITER $$
CREATE PROCEDURE issueCertificates()
BEGIN
    DECLARE v_start INT;

    -- Get the last certificateId or 0 if none exist
    SET v_start = IFNULL((SELECT MAX(certificateId) FROM certificates), 0);

    -- Initialize sequence variable
    SET @cert_seq := v_start;

    -- Insert certificates for eligible students
    INSERT INTO certificates(certificateId, studentId, courseId, issueDate)
    SELECT 
        @cert_seq := @cert_seq + 1 AS certificateId,
        e.studentId,
        e.courseId,
        CURDATE()
    FROM enrollments e

    -- Only students who completed all modules
    JOIN (
        SELECT mp.studentId, mp.courseId
        FROM moduleprogress mp
        JOIN modules m
          ON mp.moduleId = m.moduleId AND mp.courseId = m.courseId
        GROUP BY mp.studentId, mp.courseId
        HAVING SUM(CASE WHEN mp.completedStatus='Completed' THEN 0 ELSE 1 END) = 0
    ) completed_modules
    ON e.studentId = completed_modules.studentId
    AND e.courseId = completed_modules.courseId

    -- Only students who passed all quizzes
    JOIN (
        SELECT qa.studentId, q.courseId
        FROM quiz q
        LEFT JOIN quizattempts qa
          ON q.quizId = qa.quizId
        GROUP BY qa.studentId, q.courseId
        HAVING SUM(CASE WHEN qa.score < 5 OR qa.score IS NULL THEN 1 ELSE 0 END) = 0
    ) passed_quizzes
    ON e.studentId = passed_quizzes.studentId
    AND e.courseId = passed_quizzes.courseId

    -- Exclude students who already have a certificate
    LEFT JOIN certificates c
      ON e.studentId = c.studentId AND e.courseId = c.courseId
    WHERE c.certificateId IS NULL;

END$$

DELIMITER ;

-- calling the procedure
CALL issueCertificates();
-- Retrieving certificate details
SELECT * FROM certificates;


#9. Function to fetch student’s overall progress percentage in a course.
DELIMITER $$

CREATE FUNCTION getStudentProgress(student_id VARCHAR(4), course_id VARCHAR(2))
RETURNS DECIMAL(5,2)
DETERMINISTIC
BEGIN
    DECLARE total_modules INT;
    DECLARE completed_modules INT;
    DECLARE progress DECIMAL(5,2);

    -- Count total modules in the course
    SELECT COUNT(*) INTO total_modules
    FROM modules
    WHERE courseId = course_id;

    -- Count completed modules by the student
    SELECT COUNT(*) INTO completed_modules
    FROM moduleprogress
    WHERE studentId = student_id
      AND courseId = course_id
      AND completedStatus = 'Completed';

    -- Calculate progress percentage
    IF total_modules = 0 THEN
        SET progress = 0;
    ELSE
        SET progress = (completed_modules / total_modules) * 100;
    END IF;

    RETURN ROUND(progress, 2);
END$$

DELIMITER ;

-- Display student details,course details and progress percentage on the particular course
SELECT s.studentId, s.studentName, c.courseId, c.courseName,
       getStudentProgress(s.studentId, c.courseId)  'Progress Percentage'
FROM students s
JOIN enrollments e ON s.studentId = e.studentId
JOIN courses c ON e.courseId = c.courseId
ORDER BY s.studentId, c.courseId;
