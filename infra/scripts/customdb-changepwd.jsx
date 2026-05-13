function changePassword(email, newPassword, callback) {
    // This script should change the password stored for the current user in your
    // database. It is executed when the user clicks on the confirmation link
    // after a reset password request.
    // The content and behavior of password confirmation emails can be customized
    // here: https://manage.auth0.com/#/emails
    // The `newPassword` parameter of this function is in plain text. It must be
    // hashed/salted to match whatever is stored in your database.
    //
    // There are three ways that this script can finish:
    // 1. The user's password was updated successfully:
    //     callback(null, true);
    // 2. The user's password was not updated:
    //     callback(null, false);
    // 3. Something went wrong while trying to reach your database:
    //     callback(new Error("my error message"));
    //
    // If an error is returned, it will be passed to the query string of the page
    // where the user is being redirected to after clicking the confirmation link.
    // For example, returning `callback(new Error("error"))` and redirecting to
    // https://example.com would redirect to the following URL:
    //     https://example.com?email=alice%40example.com&message=error&success=false
  
      var fetch = require('node-fetch@2.6.1');
    var qs = require('querystring');
    var jws = require('jws@3.2.2');
    var base64 = require("Base64");
    
    const url = configuration.CUSTOM_IDP_CLIENT_ORGURL + '/oauth2/v1/token';
    const getuser_url = configuration.CUSTOM_IDP_CLIENT_ORGURL + '/admin/v1/Users?filter=userName eq \"'+email+'\"';
    const changepwd_url = configuration.CUSTOM_IDP_CLIENT_ORGURL + '/admin/v1/UserPasswordChanger/';  
  
    
    const body = { grant_type: 'client_credentials',
                  scope: 'urn:opc:idm:__myscopes__'
    };
    
    //const changepwd_body = {
    //  password: newPassword,
    //  schemes: '[urn:ietf:params:scim:schemas:oracle:idcs:UserPasswordChanger]'
    //};
    
    var changepwd_body = {};
    changepwd_body.password = newPassword;
    changepwd_body.schemas = [];
    changepwd_body.schemas.push('urn:ietf:params:scim:schemas:oracle:idcs:UserPasswordChanger');
    
  
    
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
      
      //Search user by Email to get User id of the user.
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
                                    
                                  //Change password Logic
                                  //const mockbin_url = 'https://c5c28f525f64446681c95586bd8030fd.api.mockbin.io/';
                            //fetch(mockbin_url, {
                          fetch(changepwd_url+response.Resources[0].id, {
                                  method: 'PUT',
                                  headers: {
                      'Content-Type': 'application/json',
                      'Accept': '*/*',
                                    'Authorization': 'Bearer '+ json.access_token
                                  },
                                  body: JSON.stringify(changepwd_body),
                                    })
                                .then (response => {
                        if (response.status !== 200) {
                              return response.json()
                                .then(function(json) {
                                      return Promise.reject(new Error(json.error_description));
                                });
                            }
                            return response.json();
                      })
                                .then (response => {
                        return callback(null, true);
                      });
                          
                  });
      
    })
      .catch(function(error) {
        return callback(error);
    });
  
  }
  