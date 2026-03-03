import 'package:flutter/material.dart';
import 'package:flutter_remote_display/services/stream_deck_layout.dart';
import 'package:flutter_remote_display/services/stream_deck_controller.dart';
import 'package:flutter_remote_display/services/stream_deck_handler.dart';
import 'package:flutter_remote_display/ui/sample_page.dart';

class StreamDeckApp extends StatelessWidget {
  const StreamDeckApp({super.key, required this.controller});

  final StreamDeckController controller;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      key: controller.capture.boundaryKey,
      child: SizedBox(
        width: StreamDeckLayout.canvasWidth,
        height: StreamDeckLayout.canvasHeight,
        child: StreamDeckScope(
          client: controller.client,
          captureService: controller.capture,
          child: MaterialApp(
            title: 'SD Flutter Display',
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(
                seedColor: Colors.deepPurple,
              ),
            ),
            home: const SamplePage(),
          ),
        ),
      ),
    );
  }
}
