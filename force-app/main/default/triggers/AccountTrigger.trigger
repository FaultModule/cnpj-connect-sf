trigger AccountTrigger on Account (before insert) {
    System.enqueueJob(new CNPJIntegrationQueable(Trigger.new));
}