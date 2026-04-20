import 'package:blinkit_app/repository/widgets/uihelper.dart';
import 'package:flutter/material.dart';

class Cartscreen extends StatelessWidget {
  TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 40),
          Stack(
            children: [
              Container(
                height: 200,
                width: double.infinity,
                color: Color(0XFFF7CB45),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(height: 40),
                    Row(
                      children: [
                        SizedBox(width: 10),
                        Uihelper.CustomText(
                          text: "Blinkit in",
                          color: Color(0XFF000000),
                          fontweight: FontWeight.bold,
                          fontsize: 14,
                          fontFamily: "bold",
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        SizedBox(width: 10),
                        Uihelper.CustomText(
                          text: "15 minuts",
                          color: Color(0XFF000000),
                          fontweight: FontWeight.bold,
                          fontsize: 20,
                          fontFamily: "bold",
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        SizedBox(width: 10),
                        Uihelper.CustomText(
                          text: "Home : ",
                          color: Color(0XFF000000),
                          fontweight: FontWeight.bold,
                          fontsize: 14,
                        ),
                        SizedBox(width: 5),
                        Uihelper.CustomText(
                          text: "Vivek Sharma , BM Tower , Lucknow",
                          color: Color(0XFF000000),
                          fontweight: FontWeight.bold,
                          fontsize: 14,
                          fontFamily: "regular",
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Positioned(
                right: 22,
                top: 55,
                child: CircleAvatar(
                  radius: 15,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, color: Colors.black, size: 25),
                ),
              ),
              Positioned(
                child: Uihelper.CustomTextField(
                  controller: searchController,
                ),
                bottom: 35,
                left: 10,
              )
            ],
          ),
          SizedBox(height: 20),
          Uihelper.CustomImage(img: 'shopping-cart.png'),
          SizedBox(height: 20),
          Uihelper.CustomText(
              text: "Reordering will be easy",
              color: Color(0XFF000000),
              fontweight: FontWeight.bold,
              fontsize: 16,
              fontFamily: "bold"),
          SizedBox(height: 10),
          Uihelper.CustomText(
            text: "Items you order will show up here so you can buy",
            color: Color(0XFF000000),
            fontweight: FontWeight.bold,
            fontsize: 12,
          ),
          SizedBox(height: 30),
          Row(
            children: [
              SizedBox(width: 20),
              Uihelper.CustomText(
                  text: "Best Seller",
                  color: Color(0XFF000000),
                  fontweight: FontWeight.bold,
                  fontsize: 20,
                  fontFamily: 'bold'),
            ],
          ),
          SizedBox(height: 20),
          // --- UPDATED PRODUCT ROW ---
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: 20),
                _buildProductCard("milk.png", "Amul Taaza", "12 MINS", "₹27"),
                SizedBox(width: 20),
                _buildProductCard("potato.png", "Potato (Aloo)", "10 MINS", "₹30"),
                SizedBox(width: 20),
                _buildProductCard("tomato.png", "Hybrid Tomato", "15 MINS", "₹45"),
                SizedBox(width: 20),
              ],
            ),
          )
        ],
      ),
    );
  }

  // Helper method to keep the code clean
  Widget _buildProductCard(String img, String title, String time, String price) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            Uihelper.CustomImage(img: img),
            Padding(
              padding: EdgeInsets.only(top: 80, left: 55),
              child: Uihelper.CustomButton(() {}),
            ),
          ],
        ),
        SizedBox(height: 8),
        Uihelper.CustomText(
          text: title,
          color: Colors.black,
          fontweight: FontWeight.bold,
          fontsize: 12,
        ),
        Row(
          children: [
            Icon(Icons.timer_outlined, size: 12, color: Colors.grey),
            SizedBox(width: 4),
            Uihelper.CustomText(
              text: time,
              color: Colors.grey,
              fontweight: FontWeight.normal,
              fontsize: 10,
            ),
          ],
        ),
        SizedBox(height: 4),
        Uihelper.CustomText(
          text: price,
          color: Colors.black,
          fontweight: FontWeight.bold, // Price in Bold
          fontsize: 14,
        ),
      ],
    );
  }
}