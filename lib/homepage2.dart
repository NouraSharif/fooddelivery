import 'package:flutter/material.dart';
import 'package:flutter_task/custom/custom_text.dart';

class HomePage2 extends StatefulWidget {
  const HomePage2({super.key});

  @override
  State<HomePage2> createState() => _HomePage2State();
}

class _HomePage2State extends State<HomePage2> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  Widget iconsFood(
    String textImage,
    String title,
    String subtitle,
    String price,
  ) {
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: () {},
      child: Container(
        padding: EdgeInsets.all(5),

        height: 160,
        width: 150,
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 243, 241, 241),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.asset(
                textImage,
                width: 105,
                height: 105,
                fit: BoxFit.fill,
              ),
            ),
            SizedBox(height: 5),
            Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [Text(subtitle), Text(price)],
            ),
          ],
        ),
      ),
    );
  }

  Widget iconsRow(IconData icon, String text) {
    return Row(children: [Icon(icon, color: Colors.deepOrange), Text(text)]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      drawer: Drawer(),
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: ListView(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: IconButton(
                        onPressed: () {
                          scaffoldKey.currentState!.openDrawer();
                        },
                        icon: Icon(Icons.menu),
                      ),
                    ),
                    SizedBox(width: 25),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "DELIVER TO",
                          style: TextStyle(
                            fontFamily: "ArefRuqaa",
                            fontWeight: FontWeight.bold,
                            color: Colors.deepOrange,
                          ),
                        ),
                        InkWell(
                          onTap: () {},
                          child: Row(
                            children: [
                              Text(
                                "Halal Lab office ",
                                style: TextStyle(
                                  color: const Color.fromARGB(
                                    255,
                                    125,
                                    124,
                                    124,
                                  ),
                                ),
                              ),
                              Icon(Icons.arrow_drop_down),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: IconButton(
                        color: Colors.white,
                        onPressed: () {},
                        icon: Icon(Icons.shopping_bag_outlined),
                      ),
                    ),

                    Positioned(
                      right: 1,
                      top: -9,
                      child: Container(
                        padding: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: Colors.deepOrange,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          '2',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 21,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 30),
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: ("Hey Halal,"),
                    style: TextStyle(fontSize: 16),
                  ),
                  TextSpan(
                    text: " Good Afternoon!",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            TextField(
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.grey[200],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
                hintText: "Search dishes, restaurants",
                hintStyle: TextStyle(
                  fontSize: 15,
                  color: const Color.fromARGB(255, 108, 107, 107),
                ),
                prefixIcon: Icon(Icons.search, color: Colors.grey),
                contentPadding: EdgeInsets.symmetric(vertical: 15),
              ),
            ),
            SizedBox(height: 20),
            textSeeAll("All Categories"),
            SizedBox(height: 15),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  iconsFood("images/5.jpg", "Pizza", "Starting", "\$70"),
                  SizedBox(width: 20),
                  iconsFood("images/6.png", "Burger", "Starting", "\$50"),
                  SizedBox(width: 20),
                  iconsFood("images/7.png", "Beef Purger", "Starting", "\$60"),
                ],
              ),
            ),
            SizedBox(height: 20),
            textSeeAll("Open Restaurants"),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 18),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    "images/4.jpg",
                    height: 145,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(height: 5),
                Text("Rose Garden Restaurant", style: TextStyle(fontSize: 18)),
                Text(
                  "Burger - Chicken - Rice -Wings",
                  style: TextStyle(color: Colors.grey[500], fontSize: 13),
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(child: iconsRow(Icons.star_border, " 4.7")),
                    Expanded(
                      child: iconsRow(Icons.fire_truck_outlined, " Free"),
                    ),
                    Expanded(
                      flex: 4,
                      child: iconsRow(Icons.alarm_rounded, " 20 min"),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
