import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:sihbuyer/Paymentsuccessful.dart';
import 'package:sihbuyer/Profile.dart';
import 'package:sihbuyer/productview.dart';
import 'Cart.dart';
import 'paymentmode.dart';
import 'select_field.dart';
import 'settings.dart';
import 'utils.dart';
import 'package:motion_tab_bar_v2/motion-tab-bar.dart';
import 'package:motion_tab_bar_v2/motion-tab-controller.dart';

class Home_Page extends StatefulWidget {
  const Home_Page({Key? key}) : super(key: key);

  @override
  State<Home_Page> createState() => _Home_PageState();
}

class _Home_PageState extends State<Home_Page> with TickerProviderStateMixin {
  MotionTabBarController? _motionTabBarController;

  @override
  void initState() {
// TODO: implement initState
    super.initState();
    _motionTabBarController = MotionTabBarController(
      initialIndex: 0,
      length: 5,
      vsync: this,
    );
  }

  @override
  void dispose() {
    super.dispose();
    _motionTabBarController!.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primary,
      bottomNavigationBar: MotionTabBar(
        controller:
        _motionTabBarController, // ADD THIS if you need to change your tab programmatically
        initialSelectedTab: "Home",
        useSafeArea: true, // default: true, apply safe area wrapper
        labels: const ["Home", "Category", "Cart", "Settings", "profile"],
        icons: const [
          Icons.home,
          Icons.category,
          Icons.shopping_cart_rounded,
          Icons.settings,
          Icons.person
        ],

// optional badges, length must be same with labels
        badges: [],
        tabSize: 50,
        tabBarHeight: 55,
        textStyle: TextStyle(
          fontSize: 12,
          color: secondary,
          fontWeight: FontWeight.w500,
        ),
        tabIconColor: secondary,
        tabIconSize: 28.0,
        tabIconSelectedSize: 26.0,
        tabSelectedColor: secondary,
        tabIconSelectedColor: primary,
        tabBarColor: primary,
        onTabItemSelected: (int value) {
          setState(() {
            _motionTabBarController!.index = value;
          });
        },
      ),
      body: TabBarView(
        physics:
        const NeverScrollableScrollPhysics(), // swipe navigation handling is not supported
        controller: _motionTabBarController,
        children: <Widget>[
          MainPageContentComponent(
              title: "Home Page", controller: _motionTabBarController!),
          Select_field(controller: _motionTabBarController!),
          Cart(
            controller: _motionTabBarController!,
          ),
          Settings(controller: _motionTabBarController!),
          Profile(
            controller: _motionTabBarController!,
          )
        ],
      ),
    );
  }
}

class MainPageContentComponent extends StatelessWidget {
  MainPageContentComponent({
    required this.title,
    required this.controller,
    Key? key,
  }) : super(key: key);

  final String title;
  final MotionTabBarController controller;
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
    [ "Dry Fruits","https://kumaribasket.com/wp-content/uploads/2022/07/393497851-H-scaled.jpg"]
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
          Container(
            color: Colors.red,
            width: MediaQuery.of(context).size.width,
            child: Image.asset(
              'assets/deals.png',
            ),
          ),
          SizedBox(height: MediaQuery.of(context).size.height * 0.02),
          Text("   Deals For You!",style: TextStyle(color: Colors.black,fontSize: 17,fontWeight: FontWeight.bold),),

          Expanded(
            child: GridView.count(
              // crossAxisCount is the number of columns
              crossAxisCount: 2,
              // This creates two columns with two items in each column
              children: List.generate(image.length, (index) {
                return Deals_Container(link: image[index][1],);
              }),
            ),
          )
        ],
      ),
    );
  }
}