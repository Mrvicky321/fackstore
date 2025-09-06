import 'dart:convert';

import 'package:http/http.dart' as http;

class RazorpayApi {
  static Future<String?> postrazorpay(int amount) async {
    var jsonData = {
      "amount": "$amount",
      "currency": "INR",
      "receipt": "Receipt no. 1",
      "notes": {
        "notes_key_1": "Tea, Earl Grey, Hot",
        "notes_key_2": "Tea, Earl Grey… decaf.",
      },
    };
    var basicAuth = 'Basic ' + base64Encode(utf8.encode('rzp_test_R7xQYpa54gC33c:eylAZfD3TFA7wwoHYWYw7nQg'));
    var response = await http.post(
      Uri.parse("https://api.razorpay.com/v1/orders"),
      body: jsonEncode(jsonData),
      headers: {"authorization": basicAuth},
    );

    if (response.statusCode == 200) {
      var resBody = response.body;
      dynamic jsonBody = jsonEncode(resBody);
      var dataId = jsonBody["id"];
      return dataId;
    }

    return null;
  }
}
