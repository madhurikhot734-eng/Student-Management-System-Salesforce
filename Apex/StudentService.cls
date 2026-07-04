public with sharing class StudentService {

    public static List<Student__c> getAllStudents(){

        return [
            SELECT
                Name,
                Student_ID__c,
                Department__c,
                Year__c,
                Status__c,
                Email__c,
                Phone_Number__c,
                Course__r.Name
            FROM Student__c
            ORDER BY Name
        ];
    }

}