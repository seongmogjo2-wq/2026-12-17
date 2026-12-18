import 'package:flutter/material.dart';

import 'main.dart';

final colors = [
  Colors.red,
  Colors.orange,
  Colors.yellow,
  Colors.green,
  Colors.blue,
  Colors.indigo,
];

class PageScreen extends StatefulWidget {
  @override
  State<PageScreen> createState() => _PageScreenState();
}

class _PageScreenState extends State<PageScreen> {
  final controller = PageController(viewportFraction: 0.8);
  int page = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          spacing: 8,
          children: [
            Hero(tag: 'nav0', child: Icon(Icons.view_carousel)),
            Text('PageView'),
          ],
        ),
      ),
      bottomNavigationBar: NavBar(index: 0),
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: controller,
              itemCount: colors.length,
              onPageChanged: (i) => setState(() => page = i),
              itemBuilder: (context, i) => Container(
                margin: EdgeInsets.all(16),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: colors[i],
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Text(
                  'Page ${i + 1}',
                  style: TextStyle(fontSize: 40, color: Colors.black),
                ),
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: page == 0
                    ? null
                    : () => controller.animateToPage(
                        page - 1,
                        duration: Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      ),
                icon: Icon(Icons.chevron_left),
              ),
              IconButton(
                onPressed: page == colors.length - 1
                    ? null
                    : () => controller.animateToPage(
                        page + 1,
                        duration: Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      ),
                icon: Icon(Icons.chevron_right),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
