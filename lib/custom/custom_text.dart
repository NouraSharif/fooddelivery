import 'package:flutter/material.dart';

// ignore: camel_case_types
class textSeeAll extends StatelessWidget {
  final String text;
  const textSeeAll(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(text, style: TextStyle(fontSize: 18)),
        InkWell(
          onTap: () {},
          child: Row(
            children: [
              Text("See All ", style: TextStyle(fontSize: 18)),

              Icon(Icons.arrow_forward_ios, size: 15, color: Colors.grey),
            ],
          ),
        ),
      ],
    );
  }
}
