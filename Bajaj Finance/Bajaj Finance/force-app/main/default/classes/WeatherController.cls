/**
* @File Name : WeatherController.cls
* @Description :
* @Author :
* @Last Modified By :
* @Last Modified On : February 12, 2025
* @Modification Log :
*==============================================================================
* Ver | Date | Author | Modification
*==============================================================================
* 1.0 | February 12, 2025 |   | Initial Version
**/

public with sharing class WeatherController {
	@AuraEnabled
	public static void fetchWeather(String accountId, String city) {
		WeatherService.getWeatherData(accountId, city);
	}
}