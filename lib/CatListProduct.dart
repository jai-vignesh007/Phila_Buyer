import 'package:flutter/material.dart';
import 'package:sihbuyer/productview.dart';

import 'utils.dart';
class CatLitsProduct extends StatefulWidget {
  const CatLitsProduct({Key? key}) : super(key: key);

  @override
  State<CatLitsProduct> createState() => _CatLitsProductState();
}

class _CatLitsProductState extends State<CatLitsProduct> {
  final List OrdersMadelist = [
    ["Spice",  "https://img.freepik.com/free-photo/top-view-various-indian-spices-seasonings-table_181624-58725.jpg?w=2000","50","12"],
    [ "Textile",  "https://nationaltoday.com/wp-content/uploads/2022/01/National-Textiles-Day-1200x834.jpg","50","12"],
    ["Jewelery",   "https://manubhai.in/SocialMedia/post_artworks/TT-01-24Feb2023.jpg","50","12"],
    ["Wood", "https://housing.com/news/wp-content/uploads/2023/04/What-is-timber-wood-and-which-are-the-best-types-f.jpg","50","12"],
    ["Fruits",  "https://images.healthshots.com/healthshots/en/uploads/2022/04/17151621/fruit-salad-1600x900.jpg","50","12"],
    ["Honey", "https://i0.wp.com/post.healthline.com/wp-content/uploads/2021/04/honey-1296x728-header.jpg?w=1155&h=1528","50","12"],
    [ "Dairy Product", "https://www.mishry.com/wp-content/uploads/2020/08/best-dairy-products.png","50","12"],
    ["Herbal", "https://medlineplus.gov/images/HerbalMedicine_share.jpg","50","12"],
    [ "Dry Fruits","https://kumaribasket.com/wp-content/uploads/2022/07/393497851-H-scaled.jpg","50","12"],
    ["Fruits",  "https://images.healthshots.com/healthshots/en/uploads/2022/04/17151621/fruit-salad-1600x900.jpg",],
    ["Honey", "https://i0.wp.com/post.healthline.com/wp-content/uploads/2021/04/honey-1296x728-header.jpg?w=1155&h=1528","50","12"],
    [ "Dairy Product", "https://www.mishry.com/wp-content/uploads/2020/08/best-dairy-products.png","50","12"],
    ["Herbal", "https://medlineplus.gov/images/HerbalMedicine_share.jpg","50","12"],
    [ "Dry Fruits","https://kumaribasket.com/wp-content/uploads/2022/07/393497851-H-scaled.jpg","50","12"]

  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: secondary,
        leading:
        Padding(

          padding: const EdgeInsets.only(left:20.0),
          child: GestureDetector(
              onTap: (){
                //widget.controller.index=0;
                Navigator.pop(context);
              },
              child: Image.asset('assets/appbar.png')),
        ),
        title: General_text(text: "EC - CONNECT",size:20,clr: primary),

      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(height: 10,),
            General_text(text: "DRY FRUITS",),
            GestureDetector(
              onTap: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ProductView()),
                );
              },
              child: ListView.builder(
                  padding: EdgeInsets.zero,
                  primary: false,
                  shrinkWrap: true,
                  scrollDirection: Axis.vertical,
                  itemCount: OrdersMadelist.length,
                  itemBuilder: (BuildContext context, int index) {
                    return productslist(name: OrdersMadelist[index][0], image: OrdersMadelist[index][1], price: OrdersMadelist[index][3], onPressed: () {  },);
                  }),
            ),
          ],
        ),
      ),
    );
  }
}
