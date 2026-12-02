import 'package:flutter/material.dart';
import 'color_preview_container.dart';
import 'color_sliders_section.dart';

class V3 extends StatelessWidget {
  const V3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Підбір кольорів RGB'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: const [
              ColorPreviewContainer(),
              SizedBox(height: 16),
              ColorSlidersSection(),
            ],
          ),
        ),
      ),
    );
  }
}
