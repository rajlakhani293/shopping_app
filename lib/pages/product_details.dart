import 'package:flutter/material.dart';
import 'package:shoppingapp/domin/ui_helper.dart';
import 'package:shoppingapp/services/database.dart';
import 'package:shoppingapp/services/shared_pref.dart';
import 'package:shoppingapp/widget/supprt_widget.dart';

class ProductDetails extends StatefulWidget {
  final String image, name, detail, price;
  ProductDetails({
    required this.detail,
    required this.image,
    required this.name,
    required this.price,
  });

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  String? name,mail;

  getthesharedpref()async{
    name = await SharedPredferenceHelper().getUserName();
    mail = await SharedPredferenceHelper().getUserEmail();
    setState(() {

    });
  }
  ontheload()async{
    await getthesharedpref();
    setState(() {

    });
  }

  @override
  void initState() {
    ontheload();
    super.initState();
  }

  buyProduct() async {
    try {
      Map<String, dynamic> orderInfoMap = {
        "Product": widget.name,
        "Price": widget.price,
        "Name": name,
        "Email": mail,
        "ProductImage": widget.image,
        "Status":"On the Way"
      };

      await DatabaseMethods().orderDetails(orderInfoMap);

      // Show success message to user
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("✅ Order placed successfully."),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      // Show error message to user
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("❌ Failed to place order. Please try again."),
          backgroundColor: Colors.red,
        ),
      );
    }
  }


  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Color(0xfffdf2ee),
      body: Column(
        children: [
          Expanded(
            flex: 1,
            child: Container(
              padding: EdgeInsets.only(top: 50),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Container(
                          margin: EdgeInsets.only(left: 20),
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            border: Border.all(),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Icon(Icons.arrow_back_ios_new_outlined),
                        ),
                      ),
                      Center(child: Image.network(widget.image, height: 350)),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // 💛 Lower Half - Product Details
          Expanded(
            flex: 1,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name & Price
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(widget.name, style: AppWidget.boldTextFeildStyle()),
                      Text(
                        "₹${widget.price}",
                        style: TextStyle(
                          color: Color(0xFFfd6f3e),
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  mSpacer(mHeight: 10),
                  Text("Details", style: AppWidget.semiboldTextFeildStyle()),
                  mSpacer(mHeight: 8),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Text(
                        widget.detail,
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                  mSpacer(mHeight: 10),
                  // 🔘 Buy Now Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFFfd6f3e),
                        padding: EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        buyProduct();
                      },
                      child: Text(
                        "Buy Now",
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
