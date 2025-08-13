import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sihbuyer/utils.dart';
import 'package:motion_tab_bar_v2/motion-tab-bar.dart';
import 'package:motion_tab_bar_v2/motion-tab-controller.dart';

class Profile extends StatefulWidget {
  MotionTabBarController controller;
  Profile({Key? key,required this.controller}) : super(key: key);

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> with TickerProviderStateMixin {
  late TabController _tabController;
  MotionTabBarController? _motionTabBarController;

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
  bool s=true;

  @override
  void initState() {
    _tabController = TabController(length: 2, vsync: this);
    super.initState();
    _motionTabBarController = MotionTabBarController(
      initialIndex: 1,
      length: 5,
      vsync: this,
    );
  }
  @override
  void dispose() {
    _tabController.dispose();
    _motionTabBarController!.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primary,
      appBar:  AppBar(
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
        title: General_text(text: "EC - CONNECT",size:22,clr: secondary,),

      ),


      body: Column(
        children: [
          Container(
            height: MediaQuery.of(context).size.height / 2.8,
            color: primary,
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                     CircleAvatar(
                          radius: 65,
                          backgroundColor: Colors.grey,
                          backgroundImage: NetworkImage("https://i0.wp.com/post.healthline.com/wp-content/uploads/2021/04/honey-1296x728-header.jpg?w=1155&h=1528"),
                        ),

                      Icon(
                          Icons.camera_alt,
                          color: Colors.black,
                          size: 40,
                        ),
                    ]),
                Padding(
                padding: EdgeInsets.all(8.0),
                  child: Text("CHANDLER BING" ,style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),),
              ),
                Padding(
                  padding: EdgeInsets.only(top: 6),
                  child: Text("NEY YORK" ,style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),),
                ),
              ],
            ),
          ),
          Material(
            color: const Color(0xff058240),
            child: TabBar(
              unselectedLabelColor: Colors.white,
              labelColor: const Color(0xffFFE042),
              tabs: [
                const Tab(
                  text: 'Orders Made',
                ),
                const Tab(
                  text: 'History of Orders',
                )
              ],
              controller: _tabController,
              indicatorSize: TabBarIndicatorSize.tab,
              //indicatorColor: ,
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
            ListView.builder(
            padding: EdgeInsets.zero,
                primary: false,
                shrinkWrap: true,
                scrollDirection: Axis.vertical,
                itemCount: OrdersMadelist.length,
                itemBuilder: (BuildContext context, int index) {
                  return productslist(name: OrdersMadelist[index][0], image: OrdersMadelist[index][1], arriving_date: OrdersMadelist[index][2], price: OrdersMadelist[index][3], onPressed: () {  },);
                }),
                ListView.builder(
                    padding: EdgeInsets.zero,
                    primary: false,
                    shrinkWrap: true,
                    scrollDirection: Axis.vertical,
                    itemCount: OrdersMadelist.length,
                    itemBuilder: (BuildContext context, int index) {
                      return productslist(name: OrdersMadelist[index][0], image: OrdersMadelist[index][1], delivery_date: OrdersMadelist[index][2], price: OrdersMadelist[index][3], onPressed: () {  },);
                    }),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
