import 'package:flutter/material.dart';
import 'package:flutter_overlay_window/flutter_overlay_window.dart';
import 'package:permission_handler/permission_handler.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

@pragma("vm:entry-point")
void overlayMain() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: DynamicIslandWidget(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(useMaterial3: true),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isIslandActive = false;

  Future<void> _toggleIsland() async {
    final bool hasOverlay = await FlutterOverlayWindow.isPermissionGranted();
    if (!hasOverlay) {
      await FlutterOverlayWindow.requestPermission();
      return;
    }
    await Permission.microphone.request();

    if (isIslandActive) {
      await FlutterOverlayWindow.closeOverlay();
      setState(() => isIslandActive = false);
    } else {
      await FlutterOverlayWindow.showOverlay(
        height: 110,
        width: 300,
        alignment: OverlayAlignment.topCenter,
        flag: OverlayFlag.defaultFlag,
        enableDrag: true,
        overlayTitle: "AI Dynamic Island",
        overlayContent: "Active",
      );
      setState(() => isIslandActive = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0B0F),
      appBar: AppBar(
        title: const Text("AI Dynamic Island"),
        centerTitle: true,
        backgroundColor: Colors.transparent,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.graphic_eq, size: 72, color: Colors.cyanAccent),
              const SizedBox(height: 20),
              Text(
                isIslandActive ? "Island Active" : "Island Off",
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text(
                "Turn on pannittu Island-ah drag panni un camera cutout-la exact-ah set panniko.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: _toggleIsland,
                icon: Icon(isIslandActive ? Icons.stop : Icons.play_arrow),
                label: Text(isIslandActive ? "Stop Island" : "Start Island"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: isIslandActive ? Colors.redAccent : Colors.cyanAccent,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DynamicIslandWidget extends StatefulWidget {
  const DynamicIslandWidget({super.key});

  @override
  State<DynamicIslandWidget> createState() => _DynamicIslandWidgetState();
}

class _DynamicIslandWidgetState extends State<DynamicIslandWidget> {
  bool expanded = false;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Center(
        child: GestureDetector(
          onTap: () => setState(() => expanded = !expanded),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 280),
            curve: Curves.easeOutBack,
            width: expanded ? 280 : 120,
            height: expanded ? 84 : 36,
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(40),
              border: Border.all(
                color: expanded ? Colors.cyanAccent : Colors.white24,
                width: expanded ? 1.5 : 0.8,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  expanded ? Icons.mic : Icons.circle,
                  color: Colors.cyanAccent,
                  size: expanded ? 26 : 10,
                ),
                if (expanded) ...[
                  const SizedBox(width: 10),
                  const Text(
                    "Listening...",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
