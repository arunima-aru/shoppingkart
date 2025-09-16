import 'package:flutter/material.dart';

class IconStepper extends StatelessWidget {
  final int currentStep;
  final List<IconData> icons;

  const IconStepper({
    required this.currentStep,
    required this.icons,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(icons.length * 2 - 1, (index) {
        if (index.isEven) {
          final stepIndex = index ~/ 2;
          final isActive = stepIndex <= currentStep;
          return CircleAvatar(
            radius: 20,
            backgroundColor: isActive ? Colors.blue : Colors.grey.shade300,
            child: Icon(
              icons[stepIndex],
              color: isActive ? Colors.white : Colors.grey,
              size: 20,
            ),
          );
        } else {
          return Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final dotCount = (constraints.maxWidth / 8).floor();
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(dotCount, (_) {
                    return Container(
                      width: 4,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey,
                        shape: BoxShape.circle,
                      ),
                    );
                  }),
                );
              },
            ),
          );
        }
      }),
    );
  }
}