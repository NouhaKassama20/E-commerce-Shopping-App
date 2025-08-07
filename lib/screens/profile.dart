import 'package:flutter/material.dart';
import '../widgets/custom_list_tile.dart';
import 'inner_screens/correct_wishlist.dart';
import 'loginScreen.dart';
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Visibility(
            visible: false,
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Text(
                "Please login to have ultimate access.",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[700],
                ),
              ),
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Row(
              children: [
                Container(
                  height: 60,
                  width: 60,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    border: Border.all(
                      color: Colors.purple,
                      width: 3,
                    ),
                    image: DecorationImage(
                      image: AssetImage("assets/profile/man.jpg"),
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
                SizedBox(
                  width: 12,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("John John",),
                    Text("JohnJohn@gmail.com",),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0,vertical: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("General",),
                CustomListTile(
                  imagePath: "assets/profile/orders.png",
                  text: "All orders",
                  function: (){},
                ),
                CustomListTile(
                  imagePath: "assets/profile/wishlist.png",
                  text: "Wishlist",
                  function: (){
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => wishListScreen()),
                    );
                  },
                ),
                CustomListTile(
                  imagePath: "assets/profile/address.png",
                  text: "Address",
                  function: (){},
                ),
                Divider(
                  thickness: 1,
                ),
                SizedBox(
                  height: 10,
                ),
                Text("Settings",),
                Divider(
                  thickness: 1,
                ),
                SizedBox(
                  height: 10,
                ),
                Center(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    )
                  ),
                  onPressed: (){
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => loginScreen(),
                      ),
                    );
                  },
                  icon: Icon(Icons.login, color: Colors.white,),
                  label: Text("Login"),
                ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}