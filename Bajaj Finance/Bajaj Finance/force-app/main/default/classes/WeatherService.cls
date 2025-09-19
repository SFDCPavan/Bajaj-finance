public with sharing class WeatherService {
    private static final String BASE_URL = 'https://api.openweathermap.org/data/2.5/weather?q=';
    private static final String API_KEY = '13b5f9a03c60f05138976eb5392f382a'; // Replace with your API Key

    @future(callout=true) // Allows async callout
    public static void getWeatherData(String accountId, String city) {
        try {
            String requestUrl = BASE_URL + city + '&appid=' + API_KEY + '&units=metric';
            Http http = new Http();
            HttpRequest request = new HttpRequest();
            request.setEndpoint(requestUrl);
            request.setMethod('GET');

            HttpResponse response = http.send(request);

            if (response.getStatusCode() == 200) {
                // Parse JSON Response
                Map<String, Object> jsonResponse = (Map<String, Object>) JSON.deserializeUntyped(response.getBody());
                Map<String, Object> mainData = (Map<String, Object>) jsonResponse.get('main');
                Decimal temperature = (Decimal) mainData.get('temp');

                // Update Account Record
                updateAccountWithWeather(accountId, temperature);
            } else {
                System.debug('Error: ' + response.getStatus());
            }
        } catch (Exception e) {
            System.debug('Exception: ' + e.getMessage());
        }
    }

    private static void updateAccountWithWeather(String accountId, Decimal temperature) {
        Account acc = [SELECT Id, Name FROM Account WHERE Id = :accountId LIMIT 1];
        acc.Weather_Temperature__c = temperature; // Custom field on Account
        update acc;
    }
}