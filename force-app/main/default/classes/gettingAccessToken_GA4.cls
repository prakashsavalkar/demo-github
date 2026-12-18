public class gettingAccessToken_GA4 {
	
    public static void get_Access_Token_UsingRefreshToken(){
        HttpRequest req = new HttpRequest();
       // Id : 778424646940-puf0jkujrj5ol4pb0j3dbrs9nm60ueuq.apps.googleusercontent.com
       // secret : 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
		//String clientId = '778424646940-puf0jkujrj5ol4pb0j3dbrs9nm60ueuq.apps.googleusercontent.com';
		//String clientSecret = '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';
		//String refreshToken = '1//0gk9rM1NI9mRpCgYIARAAGBASNwF-L9Ir5BnUpb06e4Hj61zBdcNubpS_4iSFNrHBwIWnYIoPbzXqNE_a-z3-SNTeZYyXp45FtXY';
        req.setEndpoint('https://oauth2.googleapis.com/token');
        String SCOPE='openid https://www.googleapis.com/auth/userinfo.email https://www.googleapis.com/auth/userinfo.profile';
        String bodyRequest = '';
        //bodyRequest ='client_id='+EncodingUtil.urlEncode(clientId,'UTF-8');
        //bodyRequest +='&client_secret='+EncodingUtil.urlEncode(clientSecret, 'UTF-8');
        //bodyRequest +='&refresh_token='+EncodingUtil.urlEncode(refreshToken, 'UTF-8');
        bodyRequest +='&grant_type=refresh_token';
        
        req.setBody(bodyRequest);
        req.setHeader('Content-length', String.valueOf(bodyRequest.length()));
        req.setHeader('Content-Type', 'application/x-www-form-urlencoded');
        req.setMethod('POST');
        Http http = new Http();
        HttpResponse res = http.send(req);
        if (res.getStatusCode() == 200) {
            String response = res.getbody();
            System.debug('response Refreshed an access token ==> '+response);
            Map<String, Object> responseMap = (Map<String, Object>) JSON.DeserializeUntyped(response);
            System.debug('responseMap ==> '+responseMap);
        } else {
            System.debug('Refresh token error ===>'+res.getStatusCode());
        }
    }
}

/*
response Refreshed an access token ==> 
{
  "access_token": "ya29.a0Ad52N39CyIrVHU9n7pIk_paE7ZjDBChZ7xvcFGAAp6dbdVYmk60pMTt5tFeEaxwZL51EXxBPUPg-Ka6xkMwKZWMZl4YBVw_m2MU7d2KloQxP3qzYoLQVgnA0Q2dxzpChIqr7N38lXC-w3gsrVsyXpzDMGsq60iEH1wnj0waCgYKAe4SARISFQHGX2MibjV--lBCB6DaYY5zcOV1Sg0173",
  "expires_in": 3599,
  "scope": "https://www.googleapis.com/auth/analytics",
  "token_type": "Bearer"
}

responseMap ==> 
{
	access_token=ya29.a0Ad52N39lMjPNmkKWqtO5M6lWOGPqwzDa_Wy-43Ttj7pu-seerxk9iWWFR_pb39jOktxnSl8VdBqGPVcA3kdEah4a12NzmRDHHYD7nN1zACPwF5QGgODSA41BqIsbfWp1-XF0PyH_UQf4Hx308A2HFeXLAdTudcRiTm0i6QaCgYKAbYSARISFQHGX2MimBKiQoMM-1mhlfD63aQuMQ0173, 
	expires_in=3599, 
	scope=https://www.googleapis.com/auth/analytics, 
	token_type=Bearer
}

*/