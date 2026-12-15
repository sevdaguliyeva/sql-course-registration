-- Q1: Bütün tələbələri ada görə A-dan Z-yə sırala.
SELECT StudentID, StudentName, StudentEmail
FROM Students
ORDER BY StudentName;

-- Q2: Krediti 4 və daha çox olan bütün kursları göstər.
SELECT CourseCode, CourseTitle, Credits
FROM Courses
WHERE Credits >= 4
ORDER BY Credits DESC, CourseCode;

-- Q3: Adı N hərfi ilə başlayan tələbələri tap.
SELECT StudentID, StudentName
FROM Students
WHERE StudentName LIKE 'N%';

-- Q4: Hər qeydiyyatı tələbənin adı, kursun adı, semestr və qiymətlə göstər.
SELECT s.StudentName, c.CourseTitle, e.Semester, e.Grade
FROM Enrollments e
JOIN Students s ON s.StudentID  = e.StudentID
JOIN Courses  c ON c.CourseCode = e.CourseCode
ORDER BY e.Semester, s.StudentName;

-- Q5: Hər kursu müəllimin adı və fakültənin adı ilə birlikdə göstər.
SELECT c.CourseCode, c.CourseTitle, i.InstructorName, d.DeptName
FROM Courses c
JOIN Instructors i ON i.InstructorID = c.InstructorID
JOIN Departments d ON d.DeptID       = c.DeptID
ORDER BY d.DeptName, c.CourseCode;

-- Q6: Hər kursdakı tələbələrin sayını göstər (0 tələbəsi olan kurslar da daxil).
SELECT c.CourseCode, c.CourseTitle, COUNT(e.StudentID) AS student_count
FROM Courses c
LEFT JOIN Enrollments e ON e.CourseCode = c.CourseCode
GROUP BY c.CourseCode, c.CourseTitle
ORDER BY student_count DESC, c.CourseCode;

-- Q7: Hər kursun orta qiymətini göstər, yalnız ən azı 3 tələbəsi olan kurslar üçün.
SELECT c.CourseCode, c.CourseTitle, ROUND(AVG(e.Grade), 2) AS avg_grade
FROM Courses c
JOIN Enrollments e ON e.CourseCode = c.CourseCode
GROUP BY c.CourseCode, c.CourseTitle
HAVING COUNT(e.StudentID) >= 3
ORDER BY avg_grade DESC;

-- Q8: Payız 2026 semestrində 3-dən çox kurs götürən tələbələri tap.
SELECT s.StudentID, s.StudentName, COUNT(*) AS course_count
FROM Students s
JOIN Enrollments e ON e.StudentID = s.StudentID
WHERE e.Semester = 'Payız 2026'
GROUP BY s.StudentID, s.StudentName
HAVING COUNT(*) > 3
ORDER BY course_count DESC, s.StudentID;

-- Q9: Orta qiyməti bütün tələbələrin orta qiymətindən yüksək olan tələbələri tap.
SELECT s.StudentID, s.StudentName, ROUND(AVG(e.Grade), 2) AS avg_grade
FROM Students s
JOIN Enrollments e ON e.StudentID = s.StudentID
GROUP BY s.StudentID, s.StudentName
HAVING AVG(e.Grade) > (SELECT AVG(Grade) FROM Enrollments)
ORDER BY avg_grade DESC;

-- Q10: Hər tələbənin Payız 2026 semestrində götürdüyü ümumi krediti çoxdan aza göstər.
SELECT s.StudentID, s.StudentName, COALESCE(SUM(c.Credits), 0) AS total_credits
FROM Students s
LEFT JOIN Enrollments e ON e.StudentID = s.StudentID AND e.Semester = 'Payız 2026'
LEFT JOIN Courses c     ON c.CourseCode = e.CourseCode
GROUP BY s.StudentID, s.StudentName
ORDER BY total_credits DESC, s.StudentID;

-- Q11: UPDATE - S006 tələbəsinin Payız 2026-da LAW101 kursundakı qiyməti səhv yazılıb: 68 yox, 78.
UPDATE Enrollments
SET Grade = 78
WHERE StudentID = 'S006' AND CourseCode = 'LAW101' AND Semester = 'Payız 2026'
RETURNING *;

-- Q12: DELETE - S014 tələbəsi Payız 2026-da PHYS210 kursundan çıxır.
DELETE FROM Enrollments
WHERE StudentID = 'S014' AND CourseCode = 'PHYS210' AND Semester = 'Payız 2026'
RETURNING *;