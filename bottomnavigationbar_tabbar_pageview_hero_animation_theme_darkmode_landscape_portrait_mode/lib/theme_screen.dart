import 'package:flutter/material.dart';

import 'main.dart';

class ThemeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final tileColors = [scheme.primary, scheme.secondary, scheme.tertiary];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          spacing: 8,
          children: [
            Hero(tag: 'nav2', child: Icon(Icons.palette)),
            Text('테마'),
          ],
        ),
      ),
      bottomNavigationBar: NavBar(index: 2),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          spacing: 16,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              spacing: 8,
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => themeIndex.value = 0,
                    child: Text('화이트'),
                  ),
                ),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => themeIndex.value = 1,
                    child: Text('블루'),
                  ),
                ),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => themeIndex.value = 2,
                    child: Text('그린'),
                  ),
                ),
              ],
            ),
            SwitchListTile(
              title: Text('다크 모드'),
              value: themeMode.value == ThemeMode.dark,
              onChanged: (on) =>
                  themeMode.value = on ? ThemeMode.dark : ThemeMode.light,
            ),
            Container(
              height: 64,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [scheme.primary, scheme.tertiary],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            Row(
              spacing: 8,
              children: [
                for (final color in tileColors)
                  Expanded(
                    child: Container(
                      height: 72,
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.circular(24),
                      ),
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
