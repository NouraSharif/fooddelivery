import 'package:flutter/material.dart';
import 'package:flutter_task/custom/custom_text.dart';
import 'package:flutter_task/homepage2.dart';

class HomePage1 extends StatefulWidget {
  const HomePage1({super.key});

  @override
  State<HomePage1> createState() => _HomePage1State();
}

class _HomePage1State extends State<HomePage1> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  Widget iconsFood(
    Color colorOut,
    Color colorIcon,
    String textIcon,
    String text,
    Function()? onPressed,
  ) {
    return MaterialButton(
      padding: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      height: 65,
      minWidth: 165,
      color: colorOut,
      onPressed: onPressed,

      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(color: colorIcon, shape: BoxShape.circle),
            child: Center(
              child: Text(textIcon, style: TextStyle(fontSize: 28)),
            ),
          ),
          SizedBox(width: 8),
          Text(
            text,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
        ],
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
                contentPadding: EdgeInsets.symmetric(vertical: 25),
              ),
            ),
            SizedBox(height: 20),
            textSeeAll("All Categories"),
            SizedBox(height: 18),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  iconsFood(
                    const Color.fromARGB(255, 251, 187, 102),
                    Colors.white,
                    "🔥",
                    "All",
                    () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => HomePage2()),
                      );
                    },
                  ),
                  SizedBox(width: 10),
                  iconsFood(
                    Colors.white,
                    const Color.fromARGB(255, 245, 243, 243),
                    "🌭",
                    "Hot Dog",
                    () {},
                  ),
                  SizedBox(width: 10),
                  iconsFood(
                    Colors.white,
                    const Color.fromARGB(255, 245, 243, 243),
                    "🍔",
                    "Burger",
                    () {},
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),
            textSeeAll("Open Restaurants"),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 18),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    "images/1.jpg",
                    height: 150,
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
                SizedBox(height: 18),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    "images/2.jpg",
                    height: 150,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
