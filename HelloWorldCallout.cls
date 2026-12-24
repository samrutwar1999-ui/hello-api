public with sharing class HelloWorldCallout {
    public static String getMessage() {
        HttpRequest req = new HttpRequest();
        // Apna Render URL yahan daalein
        req.setEndpoint('https://YOUR-APP-NAME.onrender.com/hello');
        req.setMethod('GET');
        req.setTimeout(120000); // free server ko jaagne me time lagta hai

        HttpResponse res = new Http().send(req);
        if (res.getStatusCode() != 200) {
            throw new CalloutException('API error: ' + res.getStatusCode() + ' ' + res.getStatus());
        }
        Map<String, Object> body =
            (Map<String, Object>) JSON.deserializeUntyped(res.getBody());
        return (String) body.get('message');
    }
}
