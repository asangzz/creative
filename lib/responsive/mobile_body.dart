import 'package:flutter/material.dart';
import '../constants.dart';
import 'view/component/life_grid_widget.dart';
import 'view/component/circular_progress_widget.dart';

class MobileScaffold extends StatefulWidget {
  const MobileScaffold({super.key});

  @override
  State<MobileScaffold> createState() => _MobileScaffoldState();
}

class _MobileScaffoldState extends State<MobileScaffold> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: defaultBackgroundColor,
      appBar: myAppBar,
      drawer: myDrawer,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Lifetime Progress',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 20),
              Container(
                height: 400,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF111322),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const LifeGridWidget(),
              ),
              const SizedBox(height: 40),
              const Center(
                child: Column(
                  children: [
                    CircularProgressWidget(
                      progress: 0.26,
                      title: 'Life Progress',
                    ),
                    SizedBox(height: 40),
                    CircularProgressWidget(
                      progress: 0.82,
                      title: 'Year Progress',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
