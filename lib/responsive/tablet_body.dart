import 'package:flutter/material.dart';
import '../constants.dart';
import 'view/component/life_grid_widget.dart';
import 'view/component/circular_progress_widget.dart';

class TabletScaffold extends StatefulWidget {
  const TabletScaffold({super.key});

  @override
  State<TabletScaffold> createState() => _TabletScaffoldState();
}

class _TabletScaffoldState extends State<TabletScaffold> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: defaultBackgroundColor,
      appBar: myAppBar,
      drawer: myDrawer,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              flex: 3,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF111322),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const LifeGridWidget(),
              ),
            ),
            const SizedBox(height: 30),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CircularProgressWidget(
                  progress: 0.26,
                  title: 'Life',
                ),
                CircularProgressWidget(
                  progress: 0.82,
                  title: 'Year',
                ),
                CircularProgressWidget(
                  progress: 0.45,
                  title: 'Month',
                ),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
