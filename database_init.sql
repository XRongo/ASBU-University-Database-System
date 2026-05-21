CREATE TABLE DEPARTMENT (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL,
    Faculty VARCHAR(100)
);

CREATE TABLE INSTRUCTOR (
    InstructorID INT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Title VARCHAR(50),
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES DEPARTMENT(DepartmentID)
);

CREATE TABLE STUDENT (
    StudentID INT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    LanguageProficiencyStatus VARCHAR(50),
    DepartmentID INT,
    AdvisorID INT,
    FOREIGN KEY (DepartmentID) REFERENCES DEPARTMENT(DepartmentID),
    FOREIGN KEY (AdvisorID) REFERENCES INSTRUCTOR(InstructorID)
);

CREATE TABLE CLASSROOM (
    ClassroomID INT PRIMARY KEY,
    BuildingName VARCHAR(100),
    RoomNumber VARCHAR(20),
    Capacity INT
);

CREATE TABLE COURSE (
    CourseID INT PRIMARY KEY,
    CourseCode VARCHAR(20) UNIQUE NOT NULL,
    CourseName VARCHAR(100) NOT NULL,
    Credits INT,
    InstructorID INT,
    ClassroomID INT,
    FOREIGN KEY (InstructorID) REFERENCES INSTRUCTOR(InstructorID),
    FOREIGN KEY (ClassroomID) REFERENCES CLASSROOM(ClassroomID)
);

CREATE TABLE COURSE_REGISTRATION (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    AdvisorApprovalStatus VARCHAR(20),
    Semester VARCHAR(20),
    MidtermGrade DECIMAL(5,2),
    FinalGrade DECIMAL(5,2),
    FOREIGN KEY (StudentID) REFERENCES STUDENT(StudentID),
    FOREIGN KEY (CourseID) REFERENCES COURSE(CourseID)
);

CREATE TABLE COURSE_PREREQUISITE (
    CourseID INT,
    PrerequisiteCourseID INT,
    PRIMARY KEY (CourseID, PrerequisiteCourseID),
    FOREIGN KEY (CourseID) REFERENCES COURSE(CourseID),
    FOREIGN KEY (PrerequisiteCourseID) REFERENCES COURSE(CourseID)
);

CREATE TABLE CLUB (
    ClubID INT PRIMARY KEY,
    ClubName VARCHAR(100) NOT NULL,
    FoundationYear INT
);

CREATE TABLE CLUB_MEMBERSHIP (
    MembershipID INT PRIMARY KEY,
    StudentID INT,
    ClubID INT,
    JoinDate DATE,
    FOREIGN KEY (StudentID) REFERENCES STUDENT(StudentID),
    FOREIGN KEY (ClubID) REFERENCES CLUB(ClubID)
);