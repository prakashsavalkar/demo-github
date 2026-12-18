public class Integration_CurrencyConverter_Live {
    public static decimal CurrencyConverterFromEuroToInr(decimal eur){
        decimal inr = 0.0;
        String apiKey = 'qhPaKakJ4aCqalvOUflehADBimZQUN42';
        HTTP h = new HTTP();   //Http Class. Use this class to initiate an HTTP request and response.
        HTTPRequest request = new HTTPRequest(); //HttpRequest Class: Use this class to programmatically create HTTP requests like GET, POST, PATCH, PUT, and DELETE.
        HTTPResponse response = new HTTPResponse(); //HttpResponse Class: Use this class to handle the HTTP response returned by HTTP.
        request.setEndpoint('https://api.apilayer.com/exchangerates_data/convert?to={inr}&from={eur}&amount={150}');
        request.setMethod('GET');
        request.setHeader('Authorization', 'Bearer ' + apiKey); //'Authorization', 'Bearer ' + apiKey
        response = h.send(request);
        if(response.getStatusCode() != 200){
            System.debug('There was an error with Status Code ===> '+response.getStatusCode() +' and Status is ===> '+response.getStatus());
        }
        else {
            system.debug('Service request was successfull');
            Map<String, Object> result = (Map<String, Object>) json.deserializeUntyped(response.getBody());
            system.debug('Result from Server >>>>>> '+result);
            Map<String, Object> rates = (Map<String, Object>) result.get('rates');
            decimal conversionRate = (decimal)rates.get('INR');
            inr = eur * conversionRate;
            System.debug('The conversion rate EURO to INR is : '+inr);
        }
        return inr;
    }
}

/*
Integration_CurrencyConverter_Live.CurrencyConverterFromEuroToInr(150);
*/