DROP TABLE IF EXISTS Enrollments;
DROP TABLE IF EXISTS StudentPhones;
DROP TABLE IF EXISTS Courses;
DROP TABLE IF EXISTS Students;
DROP TABLE IF EXISTS Instructors;
DROP TABLE IF EXISTS Departments;

CREATE TABLE Departments (
    DeptID       INT          PRIMARY KEY,
    DeptName     VARCHAR(60)  NOT NULL UNIQUE,
    DeptBuilding VARCHAR(40)  NOT NULL
);

CREATE TABLE Instructors (
    InstructorID   INT          PRIMARY KEY,
    InstructorName VARCHAR(80)  NOT NULL,
    DeptID         INT          NOT NULL REFERENCES Departments (DeptID)
);

CREATE TABLE Students (
    StudentID    VARCHAR(10)   PRIMARY KEY,
    StudentName  VARCHAR(80)   NOT NULL,
    StudentEmail VARCHAR(100)  NOT NULL UNIQUE
);

CREATE TABLE Courses (
    CourseCode   VARCHAR(10)   PRIMARY KEY,
    CourseTitle  VARCHAR(100)  NOT NULL,
    Credits      INT           NOT NULL CHECK (Credits BETWEEN 1 AND 6),
    DeptID       INT           NOT NULL REFERENCES Departments (DeptID),
    InstructorID INT           NOT NULL REFERENCES Instructors (InstructorID)
);

CREATE TABLE Enrollments (
    StudentID   VARCHAR(10)  NOT NULL REFERENCES Students (StudentID),
    CourseCode  VARCHAR(10)  NOT NULL REFERENCES Courses (CourseCode),
    Semester    VARCHAR(20)  NOT NULL,
    Grade       DECIMAL(5,2) CHECK (Grade BETWEEN 0 AND 100),
    PRIMARY KEY (StudentID, CourseCode, Semester)
);

CREATE TABLE StudentPhones (
    StudentID  VARCHAR(10)  NOT NULL REFERENCES Students (StudentID),
    Phone      VARCHAR(20)  NOT NULL,
    PRIMARY KEY (StudentID, Phone)
);