import 'package:flutter/material.dart';
import 'login.dart';
import 'select_role.dart';
import 'utils.dart';



class UnbordingContent {
  String image;
  String title;
  String discription;

  UnbordingContent({required this.image, required this.title, required this.discription});
}

List<UnbordingContent> contents = [
  UnbordingContent(
      title: 'Explore Local Products',
      image: 'assets/onboard1.png',
      discription: "Find unique, community-crafted products right at your fingertips. Discover what your neighborhood has to offer."
  ),
  UnbordingContent(
      title: 'Confirm Order',
      image: 'assets/onboard2.png',
      discription: "Check your order details and tap 'Confirm' to proceed. Your local purchase is just a step away!"
  ),
  UnbordingContent(
      title: 'Secure Payment',
      image: 'assets/onboard3.png',
      discription: "Shop worry-free with our robust payment security. Your transactions are encrypted, and safe."
  ),
];




class Onbording extends StatefulWidget {
  @override
  _OnbordingState createState() => _OnbordingState();
}

class _OnbordingState extends State<Onbording> {
  int currentIndex = 0;
  PageController? _controller;
  @override
  void initState() {
    _controller = PageController(initialPage: 0);
    super.initState();
  }

  @override
  void dispose() {
    _controller!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primary,
      body: Column(
        children: [
          App_Corner(),
          Expanded(
            child: PageView.builder(
              controller: _controller,
              itemCount: contents.length,
              onPageChanged: (int index) {
                setState(() {
                  currentIndex = index;
                });
              },
              itemBuilder: (_, i) {
                return Padding(
                  padding: const EdgeInsets.only(left: 20,right: 20),
                  child: Column(
                    children: [
                      Image.asset(
                        contents[i].image,
                        height: MediaQuery.of(context).size.height*0.30,
                      ),
                      Text(
                        contents[i].title,
                        style: TextStyle(
                          fontSize: 25,
                          color: secondary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 20),
                      Text(
                        contents[i].discription,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors. black,
                        ),
                      )
                    ],
                  ),
                );
              },
            ),
          ),
          Container(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                contents.length,
                    (index) => buildDot(index, context),
              ),
            ),
          ),
          Container(
            height: 60,
            margin: EdgeInsets.only(left: 40,right: 40,bottom: 20,top: 20),
            width: double.infinity,
            child: ElevatedButton(
              child: Text(
                currentIndex == contents.length - 1 ? "Get Started!!" : "Next",style: TextStyle(color: secondary,fontWeight: FontWeight.bold,fontSize: 19),),
              onPressed: () {
                if (currentIndex == contents.length - 1) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => Login(),
                    ),
                  );
                }
                _controller!.nextPage(
                  duration: Duration(milliseconds: 100),
                  curve: Curves.bounceIn,
                );
              },
              // textColor: Colors.white
              style: ElevatedButton.styleFrom(
                backgroundColor: secondary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),
          ),
          currentIndex != contents.length - 1 ? GestureDetector(
            onTap: (){
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => Login(),
                ),
              );
            },
            child:
            Padding(
              padding: EdgeInsets.only(bottom: 50),
              child: Container(
                  child:Text("Skip",style:TextStyle(fontWeight: FontWeight.bold,fontSize: 18))
              ),
            ),
          ):Padding(padding: EdgeInsets.only(bottom: 50),child: Text("   ",style:TextStyle(fontWeight: FontWeight.bold,fontSize: 18)),)
        ],
      ),
    );
  }

  AnimatedContainer buildDot(int index, BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 500),
      width: currentIndex == index ? 30 : 15,
      curve:  Curves.ease,
      child: Container(
        height: 10,
        margin: EdgeInsets.only(right: 5),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: currentIndex == index ? secondary:Color(0xffD9D9D9),
        ),
      ),
    );
  }
}