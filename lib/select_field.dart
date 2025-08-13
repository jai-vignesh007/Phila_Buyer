import 'package:flutter/material.dart';
import 'package:sihbuyer/CatListProduct.dart';
import 'home.dart';
import 'utils.dart';
import 'package:motion_tab_bar_v2/motion-tab-controller.dart';


class Select_field extends StatefulWidget {
  MotionTabBarController controller;
  Select_field({Key? key,required this.controller}) : super(key: key);

  @override
  State<Select_field> createState() => _Select_fieldState();
}

class _Select_fieldState extends State<Select_field> {

  List image = [
    ["Spice",  "https://img.freepik.com/free-photo/top-view-various-indian-spices-seasonings-table_181624-58725.jpg?w=2000",],
    [ "Textile",  "https://nationaltoday.com/wp-content/uploads/2022/01/National-Textiles-Day-1200x834.jpg",],
    ["Jewelery",   "https://manubhai.in/SocialMedia/post_artworks/TT-01-24Feb2023.jpg",],
    ["Wood", "https://housing.com/news/wp-content/uploads/2023/04/What-is-timber-wood-and-which-are-the-best-types-f.jpg",],
    ["Fruits",  "https://images.healthshots.com/healthshots/en/uploads/2022/04/17151621/fruit-salad-1600x900.jpg",],
    ["Honey", "https://i0.wp.com/post.healthline.com/wp-content/uploads/2021/04/honey-1296x728-header.jpg?w=1155&h=1528",],
    [ "Dairy Product", "https://www.mishry.com/wp-content/uploads/2020/08/best-dairy-products.png",],
    ["Herbal", "https://medlineplus.gov/images/HerbalMedicine_share.jpg",],
    [ "Dry Fruits","https://kumaribasket.com/wp-content/uploads/2022/07/393497851-H-scaled.jpg"],
    ["Fruits",  "https://images.healthshots.com/healthshots/en/uploads/2022/04/17151621/fruit-salad-1600x900.jpg",],
    ["Honey", "https://i0.wp.com/post.healthline.com/wp-content/uploads/2021/04/honey-1296x728-header.jpg?w=1155&h=1528",],
    [ "Dairy Product", "https://www.mishry.com/wp-content/uploads/2020/08/best-dairy-products.png",],
    ["Herbal", "https://medlineplus.gov/images/HerbalMedicine_share.jpg",],
    [ "Dry Fruits","https://kumaribasket.com/wp-content/uploads/2022/07/393497851-H-scaled.jpg"],
    ["Spice",  "https://img.freepik.com/free-photo/top-view-various-indian-spices-seasonings-table_181624-58725.jpg?w=2000",],
    [ "Textile",  "https://nationaltoday.com/wp-content/uploads/2022/01/National-Textiles-Day-1200x834.jpg",],
    ["Jewelery",   "https://manubhai.in/SocialMedia/post_artworks/TT-01-24Feb2023.jpg",],
    ["Wood", "https://housing.com/news/wp-content/uploads/2023/04/What-is-timber-wood-and-which-are-the-best-types-f.jpg",],
    ["Fruits",  "https://images.healthshots.com/healthshots/en/uploads/2022/04/17151621/fruit-salad-1600x900.jpg",],
    ["Honey", "https://i0.wp.com/post.healthline.com/wp-content/uploads/2021/04/honey-1296x728-header.jpg?w=1155&h=1528",],
    [ "Dairy Product", "https://www.mishry.com/wp-content/uploads/2020/08/best-dairy-products.png",],

  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primary,
      appBar: AppBar(
        backgroundColor: primary,
        elevation: 0,
        title: Row(
          children: [
            Icon(
              Icons.home_sharp,
              color: secondary,
              size: 40,
            ),
            General_text(text: '  EC - CONNECT',clr: secondary,)
          ],
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: MediaQuery.of(context).size.height * 0.02),
          Row(
            children: [
              Padding(
                padding: EdgeInsets.only(left: 15.0),
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.80,
                  child: Material(
                    elevation: 3,
                    borderRadius: BorderRadius.circular(15),
                    child: TextField(
                      autofocus: false,
                      decoration: InputDecoration(
                          suffixIcon: IconButton(
                            onPressed: () {},
                            icon: Icon(
                              Icons.search,
                              color: Colors.black,
                            ),
                          ),
                          filled: true,
                          hintText: 'Search Products',
                          hintStyle: TextStyle(
                              color: Colors.grey, fontWeight: FontWeight.bold),
                          fillColor: Color(0xffFFFFFF),
                          enabledBorder: OutlineInputBorder(
                            borderSide:
                            BorderSide(color: Colors.white, width: 1.0),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                          )),
                    ),
                  ),
                ),
              ),
              IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Icons.notifications_active,
                    size: 30,
                  ))
            ],
          ),
          SizedBox(height: MediaQuery.of(context).size.height * 0.02),
          General_text(text: "   Categories"),
          SizedBox(height: 40,),
          Expanded(
            // height: MediaQuery.of(context).size.height*0.5,
            child: GridView(
              padding: EdgeInsets.only(left: 10,right: 10),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  // crossAxisSpacing: 5,
                  mainAxisSpacing: 10
              ),
              shrinkWrap: true,
              children: [
                for(var i in image)
                  Particular_Item(image: i[1], name: i[0]),
              ],
            ),
          ),
          SizedBox(height: 10,),
        ],
      ),
    );
  }
}


class Particular_Item extends StatefulWidget {
  String image,name;
  Particular_Item({Key? key,required this.image,required this.name}) : super(key: key);

  @override
  State<Particular_Item> createState() => _Particular_ItemState();
}

class _Particular_ItemState extends State<Particular_Item> {
  bool isSelect = false;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const CatLitsProduct()),
        );
      },
      child: Container(
        child: Column(
          children: [
            Stack(
                children: [
                  CircleAvatar(
                    radius: 45,
                    backgroundImage: NetworkImage(widget.image),
                  ),
                  Visibility(
                    visible: isSelect,
                    child: Container(
                      height: 90,
                      width: 90,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(45),
                        color:  Colors.white.withOpacity(0.7),

                      ),
                      child: Icon(Icons.check,color: primary,size: 40,weight: 40,),
                    ),

                  ),


                ]
            ),
            Text(widget.name,style: TextStyle(fontWeight: FontWeight.bold),)
          ],
        ),
      ),
    );
  }
}