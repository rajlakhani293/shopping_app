import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:shoppingapp/domin/ui_helper.dart';
import 'package:shoppingapp/pages/category_products.dart';
import 'package:shoppingapp/pages/product_details.dart';
import 'package:shoppingapp/services/database.dart';
import 'package:shoppingapp/services/shared_pref.dart';
import 'package:shoppingapp/widget/supprt_widget.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  bool search = false;
  List categories = [
    "assets/images/headphone_icon.png",
    "assets/images/laptop.png",
    "assets/images/watch.png",
    "assets/images/TV.png",
  ];
  List Categoryname = ["Headphones", "Laptop", "Watch", "Tv"];

  var queryResultSet = [];
  var temSearchStore = [];

  void initateSearch(String value) {
    if (value.isEmpty) {
      setState(() {
        queryResultSet = [];
        temSearchStore = [];
        search = false;
      });
      return;
    }

    String lowerCaseValue = value.toLowerCase();

    if (queryResultSet.isEmpty && value.length == 1) {
      DatabaseMethods().searchByNameStart(value).then((QuerySnapshot docs) {
        List tempList = [];

        for (var doc in docs.docs) {
          tempList.add(doc.data());
        }

        setState(() {
          queryResultSet = tempList;
          temSearchStore = tempList
              .where(
                (element) => element['UpdatedName']
                    .toString()
                    .toLowerCase()
                    .startsWith(lowerCaseValue),
              )
              .toList();
          search = true;
        });
      });
    } else {
      setState(() {
        temSearchStore = queryResultSet
            .where(
              (element) => element['UpdatedName']
                  .toString()
                  .toLowerCase()
                  .startsWith(lowerCaseValue),
            )
            .toList();
        search = true;
      });
    }
  }

  String? name;
  getthesharedpref() async {
    name = await SharedPredferenceHelper().getUserName();
    setState(() {});
  }

  ontheload() async {
    await getthesharedpref();
    setState(() {});
  }

  @override
  void initState() {
    ontheload();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff2f2ff),
      body: name == null
          ? Center(child: CircularProgressIndicator())
          : Container(
              margin: EdgeInsets.only(top: 50, left: 20, right: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Hey, $name",
                            style: AppWidget.boldTextFeildStyle(),
                          ),
                          Text(
                            "Good Morning",
                            style: AppWidget.lightTextFeildStyle(),
                          ),
                        ],
                      ),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(30),
                        child: Image.asset(
                          "assets/images/user.jpg",
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ],
                  ),

                  mSpacer(mHeight: 30),

                  // Search Box
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    width: MediaQuery.of(context).size.width,
                    child: TextField(
                      onChanged: (value) {
                        initateSearch(value.toUpperCase());
                      },
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: "Search Products",
                        hintStyle: AppWidget.lightTextFeildStyle(),
                        prefixIcon: Icon(Icons.search, color: Colors.black),
                      ),
                    ),
                  ),

                  mSpacer(mHeight: 20),

                  // Search Results or Main Content
                  search
                      ? ListView(
                          primary: false,
                          shrinkWrap: true,
                          padding: EdgeInsets.symmetric(horizontal: 10),
                          children: temSearchStore.map((element) {
                            return buildResultCard(element);
                          }).toList(),
                        )
                      : buildMainContent(),
                ],
              ),
            ),
    );
  }

  Widget buildMainContent() {
    return Column(
      children: [
        // Categories
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Categories", style: AppWidget.semiboldTextFeildStyle()),
            Text(
              "See all",
              style: TextStyle(
                color: Color(0xFFfd6f3e),
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        mSpacer(mHeight: 20),
        Row(
          children: [
            Container(
              alignment: Alignment.center,
              margin: EdgeInsets.only(right: 20),
              padding: EdgeInsets.all(25),
              height: 130,
              decoration: BoxDecoration(
                color: Color(0xFFFD6F3E),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                "All",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Expanded(
              child: Container(
                height: 130,
                child: ListView.builder(
                  itemCount: categories.length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return CategoryTitle(
                      image: categories[index],
                      name: Categoryname[index],
                    );
                  },
                ),
              ),
            ),
          ],
        ),

        mSpacer(mHeight: 30),

        // Products Section
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("All Products", style: AppWidget.semiboldTextFeildStyle()),
            Text(
              "See all",
              style: TextStyle(
                color: Color(0xFFfd6f3e),
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        mSpacer(mHeight: 20),
        buildProductList(),
      ],
    );
  }

  Widget buildProductList() {
    return Container(
      height: 240,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          buildProductCard(
            "assets/images/headphone2.png",
            "HeadPhone",
            "₹3500",
          ),
          buildProductCard("assets/images/watch2.png", "Watch", "₹18000"),
          buildProductCard("assets/images/laptop2.png", "Laptop", "₹65000"),
        ],
      ),
    );
  }

  Widget buildProductCard(String img, String title, String price) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20),
      margin: EdgeInsets.only(right: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Image.asset(img, height: 150, width: 150, fit: BoxFit.cover),
          Text(title, style: AppWidget.semiboldTextFeildStyle()),
          mSpacer(),
          Row(
            children: [
              Text(
                price,
                style: TextStyle(
                  color: Color(0xFFfd6f3e),
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              mSpacer(mWidth: 30),
              Container(
                padding: EdgeInsets.all(2),
                decoration: BoxDecoration(
                  color: Color(0xFFfd6f3e),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Icon(Icons.add, color: Colors.white),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildResultCard(data) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetails(
              detail: data['Detail'],
              image: data['ProductImages'],
              name: data['Name'],
              price: data['Price'],
            ),
          ),
        );
      },
      child: Container(
        height: 100,
        margin: EdgeInsets.symmetric(vertical: 5),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                data['Image'],
                height: 50,
                width: 50,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(width: 10),
            Text(data['Name'], style: AppWidget.semiboldTextFeildStyle()),
          ],
        ),
      ),
    );
  }
}

class CategoryTitle extends StatelessWidget {
  String image, name;
  CategoryTitle({required this.image, required this.name});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CategoryProducts(category: name),
          ),
        );
      },
      child: Container(
        padding: EdgeInsets.all(20),
        margin: EdgeInsets.only(right: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset(image, height: 50, width: 50, fit: BoxFit.cover),
            Icon(Icons.arrow_forward),
          ],
        ),
      ),
    );
  }
}
