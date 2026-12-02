import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/color_provider.dart';

class ColorSlidersSection extends StatelessWidget {
  const ColorSlidersSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ColorProvider>(
      builder: (context, colorProvider, child) {
        return Card(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Налаштування RGB',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.refresh),
                      tooltip: 'Скинути кольори',
                      onPressed: () => colorProvider.reset(),
                    ),
                  ],
                ),
                const Divider(),
                _buildSliderRow(
                  label: 'Червоний (Red)',
                  value: colorProvider.red,
                  activeColor: Colors.red,
                  onChanged: (val) => colorProvider.setRed(val),
                ),
                _buildSliderRow(
                  label: 'Зелений (Green)',
                  value: colorProvider.green,
                  activeColor: Colors.green,
                  onChanged: (val) => colorProvider.setGreen(val),
                ),
                _buildSliderRow(
                  label: 'Синій (Blue)',
                  value: colorProvider.blue,
                  activeColor: Colors.blue,
                  onChanged: (val) => colorProvider.setBlue(val),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSliderRow({
    required String label,
    required double value,
    required Color activeColor,
    required ValueChanged<double> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: activeColor.withValues(alpha: 0.9),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: activeColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '${value.round()}',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: activeColor,
                ),
              ),
            ),
          ],
        ),
        SliderTheme(
          data: SliderThemeData(
            activeTrackColor: activeColor,
            thumbColor: activeColor,
            overlayColor: activeColor.withValues(alpha: 0.2),
            inactiveTrackColor: activeColor.withValues(alpha: 0.2),
          ),
          child: Slider(
            value: value,
            min: 0,
            max: 255,
            divisions: 255,
            label: '${value.round()}',
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}
