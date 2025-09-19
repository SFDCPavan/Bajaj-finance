import { LightningElement, api, track } from 'lwc';
import fetchWeather from '@salesforce/apex/WeatherController.fetchWeather';

export default class WeatherButton extends LightningElement {
    @api recordId;
    @track city = 'London';

    handleCityChange(event) {
        this.city = event.target.value;
    }

    fetchWeather() {
        fetchWeather({ accountId: this.recordId, city: this.city })
            .then(() => {
                console.log('Weather data fetched successfully');
            })
            .catch(error => {
                console.error('Error fetching weather:', error);
            });
    }


//     🚀 Your Integration Summary
// ✅ Type: Request & Response (Synchronous)
// ✅ Method: Apex HTTP Callout (REST API)
// ✅ Use Case: Fetching real-time weather data from an external system
}