namespace viastoryboard.db;

entity Students {
  key studentId : String(10);
  name          : String(100);
  department    : String(50);
  year          : Integer;
  course        : Association to Courses;
  enrollments   : Composition of many Enrollments
                    on enrollments.student = $self;
}

entity Courses {
  key courseCode : String(10);
  title          : String(100);
  credits        : Integer;
  students       : Association to many Students
                     on students.course = $self;
}

entity Enrollments {
  key enrollmentId : Integer;
  semester         : String(10);
  grade            : String(2);
  student          : Association to Students;
}
