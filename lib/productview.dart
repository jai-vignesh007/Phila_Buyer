import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sihbuyer/Cart.dart';
import 'package:sihbuyer/paymentmode.dart';
import 'package:sihbuyer/utils.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_image_slideshow/flutter_image_slideshow.dart';


class ProductView extends StatefulWidget {
  const ProductView({Key? key}) : super(key: key);

  @override
  State<ProductView> createState() => _ProductViewState();
}


class _ProductViewState extends State<ProductView> {
  final List<String> imgList = [
    'https://img.freepik.com/free-photo/top-view-various-indian-spices-seasonings-table_181624-58725.jpg?w=2000',
    'https://img.freepik.com/free-photo/top-view-various-indian-spices-seasonings-table_181624-58725.jpg?w=2000',
    'https://img.freepik.com/free-photo/top-view-various-indian-spices-seasonings-table_181624-58725.jpg?w=2000',
    'https://img.freepik.com/free-photo/top-view-various-indian-spices-seasonings-table_181624-58725.jpg?w=2000',
    'https://img.freepik.com/free-photo/top-view-various-indian-spices-seasonings-table_181624-58725.jpg?w=2000'
    ];
  final List AlsoLikelist = [
    ["Spice Textile Textile",  "https://img.freepik.com/free-photo/top-view-various-indian-spices-seasonings-table_181624-58725.jpg?w=2000","50","12"],
    [ "Textile Textile Textile",  "https://nationaltoday.com/wp-content/uploads/2022/01/National-Textiles-Day-1200x834.jpg","50","12"],
    ["Jewelery Textile",   "https://manubhai.in/SocialMedia/post_artworks/TT-01-24Feb2023.jpg","50","12"],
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
        elevation: 0,
        backgroundColor: primary,
        leading:
        Padding(
          padding: const EdgeInsets.only(left:20.0),
          child: GestureDetector(
              onTap: (){
              },
              child: Image.asset('assets/appbar.png')),
        ),
        title: General_text(text: "EC - CONNECT",size:20,clr: secondary,),

      ),
      backgroundColor: primary,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              General_text(text: " DRY FRUITS COMBO",clr: Colors.black,size: 20,),
              General_text(text: "₹999  ",clr: Color(0xff8D3636),size: 20,),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              child: ImageSlideshow(
                width: double.infinity,
                height: 250,
                initialPage: 0,
                indicatorColor: primary,
                indicatorBackgroundColor: secondary,
                children: [
                  for(var i in imgList)
                    Image.network(i,fit:  BoxFit.cover,)
                ],
                indicatorRadius: 4,
                onPageChanged: (value) {

                },
                autoPlayInterval: 3000,
                isLoop: true,
              ),
            ),
          ),
        const Padding(
        padding: EdgeInsets.fromLTRB(7,0 , 7,0),
        child: Expanded(
          child: Text(
            'It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout.',textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16),
            softWrap: false,
            maxLines: 5,
            overflow: TextOverflow.ellipsis, //new
          ),),
      ),
          Row(

            children: [
              Container(
                height: 45,
                margin: EdgeInsets.only(left: 20,right: 10,bottom: 20,top: 20),
                width: MediaQuery.sizeOf(context).width*.42,
                child: ElevatedButton(
                  child: Text(
                    "Add To Cart",style: TextStyle(color: primary,fontWeight: FontWeight.bold,fontSize: 19),),
                  onPressed: () {
                    // Navigator.push(
                    //   context,
                    //   MaterialPageRoute(builder: (context) => Cart()),
                    // );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: secondary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
              ),
              Container(
                height: 45,
                margin: EdgeInsets.only(left: 15,right: 10,bottom: 20,top: 20),
                width: MediaQuery.sizeOf(context).width*.42,
                child: ElevatedButton(
                  child: Text(
                    "Buy Now",style: TextStyle(color: primary,fontWeight: FontWeight.bold,fontSize: 19),),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => PaymentMode()),
                    );
                  },
                  // textColor: Colors.white
                  style: ElevatedButton.styleFrom(
                    backgroundColor: secondary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
              ),



            ],
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(10,10,10,10),
            child: General_text(text: "You might Also Like",clr: Colors.black,size: 22,),
          ),
      SizedBox(
        height: 180.0,
        width: double.infinity,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: 8,
          itemBuilder: (context, index) {
         return SimilarProduct(name: AlsoLikelist[index][0], image: AlsoLikelist[index][1],price: AlsoLikelist[index][3]);
          },
        ),
      )

        ],
        
      ),
    );
  }
}
