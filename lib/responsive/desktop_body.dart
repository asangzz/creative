import 'package:flutter/material.dart';
import '../constants.dart';
import 'view/component/life_grid_widget.dart';
import 'view/component/circular_progress_widget.dart';

class DesktopScaffold extends StatefulWidget {
  const DesktopScaffold({Key? key}) : super(key: key);

  @override
  State<DesktopScaffold> createState() => _DesktopScaffoldState();
}

class _DesktopScaffoldState extends State<DesktopScaffold> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: defaultBackgroundColor,
      body: Row(
        children: [
          // Sidebar
          Container(
            width: 240,
            decoration: BoxDecoration(
              color: appBarColor,
              border: Border(
                right: BorderSide(color: Colors.white.withOpacity(0.1)),
              ),
            ),
            child: myDrawer,
          ),

          // Main Content area with Life Grid
          Expanded(
            flex: 4,
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Lifetime Overview',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.settings, color: Colors.white70),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: const Color(0xFF111322),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.5),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: const LifeGridWidget(),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Right side Panel for Progress stats
          Container(
            width: 300,
            decoration: BoxDecoration(
              color: appBarColor,
              border: Border(
                left: BorderSide(color: Colors.white.withOpacity(0.1)),
              ),
            ),
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircularProgressWidget(
                  progress: 0.26,
                  title: 'Lifetime',
                ),
                SizedBox(height: 60),
                CircularProgressWidget(
                  progress: 0.82,
                  title: 'This Year',
                ),
                SizedBox(height: 60),
                CircularProgressWidget(
                  progress: 0.45,
                  title: 'This Month',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
