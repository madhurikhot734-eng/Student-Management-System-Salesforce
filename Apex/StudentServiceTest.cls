@isTest
private class StudentServiceTest {

    @isTest
    static void testGetAllStudents() {

        // Create Course
        Course__c course = new Course__c(
            Name = 'Java Programming',
            Course_Code__c = 'JV101'
        );
        insert course;

        // Create Student
        Student__c student = new Student__c(
            Name = 'Test Student',
            Student_ID__c = 'ST999',
            Department__c = 'Computer Science',
            Year__c = 'Third Year',
            Status__c = 'Active',
            Email__c = 'test@student.com',
            Phone_Number__c = '9876543210',
            Course__c = course.Id
        );
        insert student;

        Test.startTest();

        List<Student__c> students = StudentService.getAllStudents();

        Test.stopTest();

        System.assertEquals(1, students.size());
        System.assertEquals('Test Student', students[0].Name);

    }
}