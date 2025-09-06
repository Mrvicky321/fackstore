import 'package:fackstore/cart_api/cart_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    // TODO: implement initState

    var provider =Provider.of<CartProvider>(context,listen: false);
    provider.getCart();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    var provider =Provider.of<CartProvider>(context,listen: false);
    return Scaffold(
      body: Consumer<CartProvider>(builder: (context, value, child) {
        if(value.cartList.isEmpty)
          {
            return Text("No Cart");
          }
        else{
          return ListView.builder(
            itemCount: value.cartList.length,
            itemBuilder: (context, index) {
              var cartData=value.cartList[index];
              return ListTile(
                title: Text("${cartData.userId}"),
              );


          },);
        }
      },),
    );
  }
}
