public with sharing class CNPJIntegration {

    public static Payload integration(String cnpj) {
        Http http = new Http();
        HttpRequest request = new HttpRequest();
        request.setEndpoint('callout:Brasilapi/api/cnpj/v1/' + cnpj);
        request.setMethod('GET');
        HttpResponse response = http.send(request);
        system.debug('Response: ' + response.getBody());
        Payload payload = (Payload) JSON.deserialize(response.getBody(), Payload.class);
        system.debug('Payload: ' + payload);
        return payload;
    }
    
    public static void validateCNPJ(List<Account> accounts) {
        for(Account acc : accounts) {
            if(acc.Sic != null) {
                Payload payload = integration(acc.Sic);
            }
        }
    }

    class Payload{
        public String cep;
    }

}