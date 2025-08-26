import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:shoppingapp/domin/ui_helper.dart';
import 'package:shoppingapp/pages/product_details.dart';
import 'package:shoppingapp/services/database.dart';
import 'package:shoppingapp/services/shared_pref.dart';
import 'package:shoppingapp/widget/supprt_widget.dart';

class Order extends StatefulWidget {
  const Order({super.key});

  @override
  State<Order> createState() => _OrderState();
}

class _OrderState extends State<Order> {
  String? email;

  getthesharedpref() async {
    email = await SharedPredferenceHelper().getUserEmail();
    setState(() {});
  }

  Stream? orderStrem;

  getontheload() async {
    await getthesharedpref();
    orderStrem = await DatabaseMethods().getOrders(email!);
    setState(() {});
  }

  @override
  void initState() {
    getontheload();
    super.initState();
  }

  Widget allOreders() {
    return StreamBuilder(
      stream: orderStrem,
      builder: (context, AsyncSnapshot snapshot) {
        return snapshot.hasData
            ? Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: snapshot.data.docs.length,
                  itemBuilder: (context, index) {
                    DocumentSnapshot ds = snapshot.data.docs[index];
                    return Container(
                      margin: EdgeInsets.only(bottom: 15),
                      child: Material(
                        elevation: 0.8,
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          padding: EdgeInsets.all(15),
                          width: MediaQuery.of(context).size.width,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            children: [
                              Image.network(
                                ds['ProductImage'],
                                height: 100,
                                width: 100,
                                fit: BoxFit.cover,
                              ),
                              mSpacer(mWidth: 20),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    ds["Product"],
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    "₹ " + ds['Price'],
                                    style: TextStyle(
                                      color: Color(0xFFfd6f3e),
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ), Text(
                                   "Status: " + ds['Status'],
                                    style: TextStyle(
                                      color: Color(0xFFfd6f3e),
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ],

                          ),
                        ),
                      ),
                    );

                  },
                ),
              )
            : Container();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        centerTitle: true,
        title: Text("Current Orders", style: AppWidget.boldTextFeildStyle()),
      ),
      body: Container(
        margin: EdgeInsets.symmetric(horizontal: 20),
        child: Column(children: [Expanded(child: allOreders())]),
      ),
    );
  }
}
