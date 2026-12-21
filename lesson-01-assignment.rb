#Question 1:
latest_intro_course = Course.find_by(coding_class_id: CodingClass.find_by(title: 'Intro to Programming').id, trimester_id: 5).id #intro to programming course in the latest trimester
student_ids = Enrollment.where(course_id: latest_intro_course).pluck(:student_id) #get list of student ids for students taking intro programming in the latest semester
Student.where(id: student_ids) #lists students' names
student1_email = Student.where(id: student_ids).first.email
student2_email = Student.where(id: student_ids).last.email #since the emails were filtered

puts student1_email
puts student2_email


# Answer: <41><"tony_corwin@mohr.example">
#         <50><"bernita@turcotte-jacobi.test">
# Question 2:
latest_intro_courses = Course.where(trimester_id: 5) #filter for courses in the latest semester
mentor_ids = Enrollment.where(course_id: latest_intro_courses, final_grade: nil).pluck(:id) #find enrollment ids for students with no final grade yet in a course
filtered_ids = MentorEnrollmentAssignment.where(enrollment_id: mentor_ids).pluck(:mentor_id) #filter for mentor ids
mentor_emails = Mentor.where(id: filtered_ids).pluck(:email) #find associated emails with mentor_id

puts mentor_emails




# Answer: ["earle.jakubowski@damore.test", "terrence.robel@cremin.test", "beaulah_huel@huel.example"]