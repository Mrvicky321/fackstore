import 'dart:convert';

import 'package:fackstore/cart_api/cart_model.dart';
import 'package:http/http.dart' as http;

class CartApi {
  static Future<List<CartModel>?> getCartData()async{
      var response = await http.get(Uri.parse("https://fakestoreapi.com/carts"));
      if(response.statusCode==200){
        var resBody =response.body;
        var jsonString =jsonDecode(resBody);
        List<dynamic>jsonBody =jsonDecode(jsonString);
        var convertToModel=jsonBody.map((e) =>CartModel.jsonToModel(e),).toList();
        return convertToModel;
      }
      else{
        return null;
      }

    }
  static Future<List<CartModel>?>postCartData(Map<dynamic,String>data)async {
      var response = await http.post(Uri.parse("https://fakestoreapi.com/carts"),body: data);
      if(response.statusCode==200){
        var resBody =response.body;
        var jsonString =jsonDecode(resBody);
        List<dynamic>jsonBody =jsonDecode(jsonString);
        var convertToModel=jsonBody.map((e) =>CartModel.jsonToModel(e),).toList();
        return convertToModel;
      }
      else{
        return null;
      }

    }
  static Future<List<CartModel>?> updateCartData()async{
      var response = await http.put(Uri.parse("https://fakestoreapi.com/carts/{id}"));

      print(response.body);
      if(response.statusCode==200){

        var resBody =response.body;
        var jsonString =jsonDecode(resBody);
        List<dynamic>jsonBody =jsonDecode(jsonString);
        var convertToModel=jsonBody.map((e) =>CartModel.jsonToModel(e),).toList();
        return convertToModel;
      }
      else{
        return null;
      }

    }
  static Future<String?> deleteCartData()async{
      var response = await http.delete(Uri.parse("https://fakestoreapi.com/carts/{id}"));
      if(response.statusCode==200){
        return "success";
      }
      else{
        return null;
      }

    }

}

