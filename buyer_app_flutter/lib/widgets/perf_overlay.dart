import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

/// React Native–style perf overlay: FPS in a compact box (dev only).
class PerfOverlay extends StatefulWidget {
  const PerfOverlay({super.key});

  @override
  State<PerfOverlay> createState() => _PerfOverlayState();
}

class _PerfOverlayState extends State<PerfOverlay> {
  int _fps = 0;
  int _frameCount = 0;
  late Timer _timer;
  bool _running = false;

  void _onFrame(Duration _) {
    if (!_running) return;
    _frameCount++;
    SchedulerBinding.instance.scheduleFrameCallback(_onFrame);
  }

  @override
  void initState() {
    super.initState();
    if (!kDebugMode) return;
    _running = true;
    SchedulerBinding.instance.scheduleFrameCallback(_onFrame);
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      setState(() {
        _fps = _frameCount;
        _frameCount = 0;
      });
    });
  }

  @override
  void dispose() {
    _running = false;
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!kDebugMode) return const SizedBox.shrink();
    return Material(
      color: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xE6000000),
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: const Color(0x80FFFFFF), width: 1),
        ),
        child: DefaultTextStyle(
          style: const TextStyle(
            color: Color(0xFF00FF00),
            fontSize: 12,
            fontFamily: 'monospace',
            fontWeight: FontWeight.w500,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('FPS: $_fps'),
              Text('UI: $_fps'),
            ],
          ),
        ),
      ),
    );
  }
}
