import 'package:fackstore/razorpay_api.dart';
import 'package:flutter/material.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

class RazorpayScreen extends StatefulWidget {
  const RazorpayScreen({super.key});

  @override
  State<RazorpayScreen> createState() => _RazorpayScreenState();
}

class _RazorpayScreenState extends State<RazorpayScreen> {

  TextEditingController amountController =TextEditingController();

  Razorpay? razorpay;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
     razorpay =Razorpay();
    razorpay?.on(Razorpay.EVENT_PAYMENT_SUCCESS, (PaymentSuccessResponse success){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Payment success ${success.paymentId}")));
    });

    razorpay?.on(Razorpay.EVENT_PAYMENT_ERROR, (PaymentFailureResponse error){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Payment failed ${error.message}")));
    });
    razorpay?.on(Razorpay.EVENT_EXTERNAL_WALLET, (ExternalWalletResponse wallet){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Payment success ${wallet.walletName}")));
    });


  }



  @override
  void dispose(){
    amountController.clear();
    razorpay?.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
      Center(
        child: Padding(
          padding: const EdgeInsets.all(18.0),
          child: TextField(controller: amountController,decoration: InputDecoration(hintText: "Enter Amount",border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(20)))),keyboardType: TextInputType.number,),
        ),
      ),


      ElevatedButton(onPressed: () async {

            var amount = int.parse(amountController.text) *100;
            var orderId= await RazorpayApi.postrazorpay(amount);
            var options = {
              'key': 'rzp_test_R7xQYpa54gC33c',
              'amount': '$amount',
              "order_id":"$orderId",
              'name': 'Vicky Sharma.',
              'description': 'Fine T-Shirt',
              'prefill': {
                'contact': '7061979913',
                'email': 'vicky@razorpay.com'
              }
            };
            razorpay?.open(options);

      }, child: Text("Make a Payment"))

    ],),);
  }
}
