@isTest
public class TestStudentController {
    
	@testSetup
	static void setupData(){
    	List<Student__c> students = new List<Student__c>();
    	students.add(new Student__c(Name='Lera', Score__c=98));
    	students.add(new Student__c(Name='Vlad', Score__c=91));
    	students.add(new Student__c(Name='Sasha', Score__c=85));
    	students.add(new Student__c(Name='Olya', Score__c=64));
    	students.add(new Student__c(Name='Misha', Score__c=49));
		insert students;
	}
    
    @isTest
    static void testGetStudents(){
        List<Student__c> students = StudentController.getStudents();
        System.assert(students.size() == 5,
        	'Incorrect number of students in the list');
        }
  
    @isTest
    static void testStudentSort(){
        List<Student__c> students = StudentController.getStudents();
        for (Integer i = 0; i < students.size() - 1; i++){
            System.assert(students[i].Score__c >= students[i+1].Score__c,
        		'Students not sorted correctly at index ' + i);
        }
    }
    
    @isTest
    static void testTopStudents(){
        List<Student__c> students = StudentController.getTopStudents(3);
        System.assert(students.size() == 3,
        	'Incorrect number of students in the list');
    }
    
}