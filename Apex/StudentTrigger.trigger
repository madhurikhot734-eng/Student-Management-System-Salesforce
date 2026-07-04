trigger StudentTrigger on Student__c (before insert, before update) {

    for(Student__c student : Trigger.new){

        if(student.Student_ID__c != null){
            student.Student_ID__c = student.Student_ID__c.toUpperCase();
        }

    }

}