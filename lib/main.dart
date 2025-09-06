import 'package:fackstore/cart_api/cart_provider.dart';
import 'package:fackstore/cart_api/home_screen.dart';
import 'package:fackstore/product_api/product_provider.dart';
import 'package:fackstore/product_api/product_screen.dart';
import 'package:fackstore/razorpay_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main(){
  runApp(MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => CartProvider(),),
        ChangeNotifierProvider(create: (context) => ProductProvider(),),
      ],
      child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
       //home: HomeScreen(),
      home: RazorpayScreen(),
    );
  }
}
