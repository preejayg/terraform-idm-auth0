function getByEmail(email, callback) {
    // This script should retrieve a user profile from your existing database,
    // without authenticating the user.
    // It is used to check if a user exists before executing flows that do not
    // require authentication (signup and password reset).
    //
    // There are three ways this script can finish:
    // 1. A user was successfully found. The profile should be in the following
    // format: https://auth0.com/docs/users/normalized/auth0/normalized-user-profile-schema.
    //     callback(null, profile);
    // 2. A user was not found
    //     callback(null);
    // 3. Something went wrong while trying to reach your database:
    //     callback(new Error("my error message"));
  
      var fetch = require('node-fetch@2.6.1');
    var qs = require('querystring');
    var jws = require('jws@3.2.2');
    var base64 = require("Base64");
    
    const url = configuration.CUSTOM_IDP_CLIENT_ORGURL + '/oauth2/v1/token';
    const getuser_url = configuration.CUSTOM_IDP_CLIENT_ORGURL + '/admin/v1/Users?filter=userName eq \"'+email+'\"';
    
    const body = { grant_type: 'client_credentials',
                  scope: 'urn:opc:idm:__myscopes__'
    };
    
    //Client Credential Grant Flow: Get Access Token
    fetch(url, {
      method: 'POST',
      headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
          'Accept': 'application/json',
        'Authorization': 'Basic ' + base64.btoa(configuration.CUSTOM_IDP_CLIENT_CLIENTID + ":" + configuration.CUSTOM_IDP_CLIENT_SECRET)
      },
      body: qs.stringify(body),
    })
    .then(response => {
      if (response.status !== 200) {
        return response.json()
            .then(function(json) {
              return Promise.reject(new Error(json.error_description));
            });
      }
      return response.json();
    })
    .then(json =>  {
      var dt = jws.decode(json.access_token, { json: true });
      if (!dt) {
          return Promise.reject(new Error('Failed to decode Access token'));
      }
      
      //Get User Details
      fetch(getuser_url,
           {
              method: 'GET',
              headers: {
                'Authorization': 'Bearer '+ json.access_token,
              },
              })
              .then(response => {
                if (response.status !== 200) {
                  return response.json()
                    .then(function(json) {
                      return Promise.reject(new Error(json.error_description));
                    });
                }
                return response.json();
              })
              .then (response => {
                                    
                              var user = { id: response.Resources[0].id };
                          user.name =  response.Resources[0].displayName;
                          user.email = response.Resources[0].userName;
                    
                          return callback(null, user);
                  });
      
    })
      .catch(function(error) {
        return callback(error);
    });
  
  }