import 'package:fackstore/product_api/product_provider.dart';
import 'package:fackstore/product_api/update_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'add_provider_screen.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    var provider = Provider.of<ProductProvider>(context, listen: false);
    provider.getProduct();
  }
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ProductProvider>(context, listen: false);

    return SafeArea(child: Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => AddProductScreen(),));
      },child: Icon(Icons.add),),
      body: Consumer<ProductProvider>(builder: (context, value, child) {
        if(value.productList.isEmpty){
          return Text("No products");
        }else{
          return ListView.builder(
            itemCount: value.productList.length,
            itemBuilder: (context, index) {
              var product = value.productList[index];
              return ListTile(
                trailing: SizedBox(width: 100,child: Row(children: [IconButton(onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => UpdateProductScreen(id: product.id??0),));
                },
                    icon: Icon(Icons.edit)),
                  IconButton(onPressed: () {
                    provider.deleteProduct(context, product.id??0);
                  }, icon: Icon(Icons.delete))
                ],),),
                title: Text("${product?.title}"),
                subtitle: Text("${product?.description}"),
              );
            },);
        }
      },),
    ),
    );
  }
}
