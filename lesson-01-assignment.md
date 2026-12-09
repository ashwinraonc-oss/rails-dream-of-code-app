Question 1:
    Commands:
    - fil = Course.find_by(coding_class_id: CodingClass.find_by(title: 'Intro to Programming').id, trimester_id: 5).id #intro to programming course in the latest trimester
    - student_ids = Enrollment.where(course_id: fil).pluck(:student_id) #get list of student ids for students taking intro programming in the latest semester
    - Student.where(id: student_ids) #lists students' names and emails
    - Student.where(id: student_ids).first.email, Student.where(id: student_ids).last.email #since the emails were filtered
    Answer: <41><"tony_corwin@mohr.example">
            <50><"bernita@turcotte-jacobi.test">
Question 2:
    Commands:
    - fil = Course.where(trimester_id: 5) #filter for courses in the latest semester
    - mentor_ids = Enrollment.where(course_id: fil, final_grade: nil).pluck(:id) #find enrollment ids for students with no final grade yet in a course
    - filtered_ids = MentorEnrollmentAssignment.where(enrollment_id: mentor_ids).pluck(:mentor_id) #filter for mentor ids
    - Mentor.where(id: filtered_ids).pluck(:email) #find associated emails with mentor_id
    Answer:
    - ["earle.jakubowski@damore.test", "terrence.robel@cremin.test", "beaulah_huel@huel.example"]