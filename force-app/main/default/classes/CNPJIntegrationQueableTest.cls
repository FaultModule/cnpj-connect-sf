@isTest
public with sharing class CNPJIntegrationQueableTest {
    @isTest
    static void CNPJIntegrationQueableTest() {
        CNPJIntegrationQueable queable = new CNPJIntegrationQueable([SELECT Id, Name, Sic FROM Account]);
        Test.startTest();
        System.enqueueJob(queable);
        Test.stopTest();
        System.assertEquals(1, [SELECT COUNT() FROM AsyncApexJob WHERE JobType='Queueable' AND Status='Completed']);
    }
}