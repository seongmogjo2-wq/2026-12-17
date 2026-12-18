import 'package:flutter/material.dart';

import 'main.dart';

final tabNames = ['Tab 1', 'Tab 2', 'Tab 3'];
final subNames = ['Sub 1', 'Sub 2'];

class TabScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: tabNames.length,
      child: Scaffold(
        appBar: AppBar(
          title: Row(
            spacing: 8,
            children: [
              Hero(tag: 'nav1', child: Icon(Icons.tab)),
              Text('TabBar'),
            ],
          ),
          bottom: TabBar(tabs: [for (final name in tabNames) Tab(text: name)]),
        ),
        bottomNavigationBar: NavBar(index: 1),
        body: TabBarView(
          children: [
            for (final name in tabNames)
              DefaultTabController(
                length: subNames.length,
                child: Column(
                  children: [
                    TabBar.secondary(
                      tabs: [for (final sub in subNames) Tab(text: sub)],
                    ),
                    Expanded(
                      child: TabBarView(
                        children: [
                          for (final sub in subNames)
                            Center(
                              child: Text(
                                '$name $sub',
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineSmall,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
