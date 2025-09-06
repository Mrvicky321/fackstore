import 'package:fackstore/cart_api/cart_api.dart';
import 'package:fackstore/cart_api/cart_model.dart';
import 'package:flutter/cupertino.dart';

class CartProvider with ChangeNotifier{

  List<CartModel> cartList=[];

  getCart()async{

    var cart=await CartApi.getCartData();
    if(cart !=null){
      cartList.clear();
      cartList.addAll(cart);
      notifyListeners();
    }

  }


  var  idController =TextEditingController();
  var  userIdController =TextEditingController();
  var  dateController =TextEditingController();

  AddCart(BuildContext context)async{
    var data={
      "id" :idController.text,
      "userId" :userIdController.text,
      "data" :dateController.text


    };

  }

}