import 'package:flutter/material.dart';

class LightControlScreen extends StatefulWidget {
  const LightControlScreen({super.key});

  @override
  State<LightControlScreen> createState() => _LightControlScreenState();
}

class _LightControlScreenState extends State<LightControlScreen>
    with SingleTickerProviderStateMixin {
  bool _isOn = false;
  bool _showFirstText = true;
  double _brightness = 1.0;

  late AnimationController _controller;
  late Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 1));
    _glowAnimation =
        Tween<double>(begin: 1.0, end: 1.2).animate(CurvedAnimation(
          parent: _controller,
          curve: Curves.easeInOut,
        ));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleLight() {
    setState(() {
      _isOn = !_isOn;
      _showFirstText = !_showFirstText;
    });
    if (_isOn) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _isOn ? Colors.yellow[100] : Colors.grey[900],
      appBar: AppBar(
        title: const Text("💡 Light Control"),
        centerTitle: true,
        backgroundColor: Colors.amber,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedCrossFade(
              firstChild: const Text(
                "Light is OFF",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              secondChild: const Text(
                "Light is ON",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              crossFadeState: _showFirstText
                  ? CrossFadeState.showFirst
                  : CrossFadeState.showSecond,
              duration: const Duration(milliseconds: 800),
            ),
            const SizedBox(height: 30),

            // AnimatedOpacity for brightness control
            AnimatedOpacity(
              opacity: _isOn ? _brightness : 0.2,
              duration: const Duration(milliseconds: 800),
              child: AnimatedBuilder(
                animation: _glowAnimation,
                builder: (context, child) {
                  return Transform.scale(
                    scale: _isOn ? _glowAnimation.value : 1.0,
                    child: Icon(
                      Icons.lightbulb,
                      color: _isOn
                          ? Colors.yellow[600]
                          : Colors.white.withOpacity(0.5),
                      size: 160,
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: _toggleLight,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                foregroundColor: Colors.black,
                padding:
                const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25)),
              ),
              child: Text(
                _isOn ? "Turn OFF" : "Turn ON",
                style: const TextStyle(fontSize: 18),
              ),
            ),
            const SizedBox(height: 30),

            // Brightness control
            if (_isOn)
              Column(
                children: [
                  const Text(
                    "Adjust Brightness",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Slider(
                    value: _brightness,
                    onChanged: (value) {
                      setState(() {
                        _brightness = value;
                      });
                    },
                    min: 0.3,
                    max: 1.0,
                    activeColor: Colors.amber,
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}