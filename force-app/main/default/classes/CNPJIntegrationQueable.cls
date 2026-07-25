public with sharing class CNPJIntegrationQueable implements Queueable, Database.AllowsCallouts {

    private List<Account> accounts;

    public CNPJIntegrationQueable(List<Account> accounts) {
        this.accounts = accounts;
    }

    public void execute(QueueableContext context) {
        CNPJIntegration.validateCNPJ(accounts);
    }
}