#Question 1

Trimester.create(year: '2026', term: 'Spring', application_deadline: '2026-02-15', start_date: "2026-03-01", end_date: "2026-06-30")

spring2026_trimester_id = Trimester.find_by(term: 'Spring', year: '2026').id #find spring 2026 trimester id
CodingClass.all.each do |coding_class| #loop through each record in CodingClasses
    Course.create!(coding_class_id: coding_class.id, trimester_id: spring2026_trimester_id, max_enrollment: 25) #create record in Course with Spring 2026 trimester id and coding class id
end

Course.where(trimester_id: spring2026_trimester_id).each do |course|
  puts "Course #{course.id}: coding_class_id=#{course.coding_class_id}, trimester_id=#{course.trimester_id}, max_enrollment=#{course.max_enrollment}"
end

#Question 2
mentor_frank = Mentor.create!(first_name: "Frank", last_name: "Smith", email: "frank.smith@test.com") #Add mentor

available_mentor_id = nil #making variable for an available mentor

Mentor.all.each do |mentor| #loop through Mentors and find one that has at most 2 assignments
    student_count = MentorEnrollmentAssignment.where(mentor_id: mentor.id).count
    if student_count <= 2
        available_mentor_id = mentor.id
        break
    end
end

new_student_id = Student.create!(first_name: 'Shwin', last_name: 'Ra', email: 'shwinra@gmail.com').id #create new student and save id
intro_class_id = CodingClass.find_by!(title: 'Intro to Programming').id
intro_spring2026_course_id = Course.find_by!(coding_class_id: intro_class_id, trimester_id: spring2026_trimester_id).id #find intro spring 2026 course
new_student_enrollment_id = Enrollment.create!(course_id: intro_spring2026_course_id, student_id: new_student_id, final_grade: nil).id #create and save new enrollment for student
MentorEnrollmentAssignment.create!(mentor_id: available_mentor_id, enrollment_id: new_student_enrollment_id) #assign mentor to student

p Student.find(new_student_id)
p Enrollment.find(new_student_enrollment_id)
p MentorEnrollmentAssignment.find_by(enrollment_id: new_student_enrollment_id)
p Mentor.find(available_mentor_id)

#Question 3
#General idea of application (subject to change):
    #Guitar designing app - an app to help people design their dream guitar
#Who are the users of your application?
    #The users would be people who want to design a guitar
#What are the core user scenarios of features of your app?
    #The core features of the app would be creating each part of a guitar and updating each part's attributes, such as Color, Shape, Finish, Materal, String Type, etc.
    #The user can create multiple Guitars and have each one saved to their id
    #The user can change the Color, Shape, Material of the Body
    #The user can change the Color, Finish, and Material of the Neck
    #The user can change the Type of the Pickups, and the location of them (bridge or neck)
    #The user can change the color of the Tuner pegs
    #The user can change the gauge (38, 42, 46, 52, or 49) and the string type (nylon or metal) of the Strings
    #The user can delete a guitar design they no longer want
    #The user can view all of the guitar designs they have created
    #The user can name each design
#Describe the process or flow?
    #A user starts with a default value for each guitar part (body, neck, pickups, strings, tuner pegs), then has the ability to change each part to their liking by editing the attributes mentioned before.

#Question 4
#Possible Models/Tables:
    # - guitars
    #     - id (int)
    #     - name (string)
    #     - user_id (int)
    # - bodies
    #     - id (int)
    #     - guitar_id (int)
    #     - color (string)
    #     - shape (string)
    #     - material (string)
    # - necks
    #     - id (int)
    #     - guitar_id (int)
    #     - color (string)
    #     - finish (string)
    #     - material (string)
    # - pickups
    #     - id (int)
    #     - guitar_id (int)
    #     - pickup_type (string)
    #     - location (string)
    # - tuner_pegs
    #     - id (int)
    #     - guitar_id (int)
    #     - color (string)
    # - guitar_strings
    #     - id (int)
    #     - guitar_id (int)
    #     - string_type (string)
    #     - gauge (int)
    # - users
    #     - id (int)
    #     - name (string)
    #Relationships:
        #User has_many :guitars / Guitar belongs_to :user
        #Guitar has_one :body / Body belongs_to :guitar
        #Guitar has_one :neck
        #Guitar has_many :pickups
        #Guitar has_one :guitar_string
        #Guitar has_one :tuner_peg
        
    


