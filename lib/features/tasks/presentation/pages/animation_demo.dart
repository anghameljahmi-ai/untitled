import 'package:flutter/material.dart';
class AnimationDemo extends StatefulWidget {
  const AnimationDemo({super.key});
  @override
  State<AnimationDemo> createState() =>
      _AnimationDemoState();
}
class _AnimationDemoState extends State<AnimationDemo>
    with SingleTickerProviderStateMixin {

late AnimationController controller;
late Animation<double> animation;
@override
void initState() {
super.initState();

controller = AnimationController(
vsync: this,
duration: const Duration(seconds: 2),
);
animation = Tween<double>(
begin: 0,
end: 200,
).animate(controller);
}
@override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: const Text('Custom Animation'),
    ),
    body: Center(
      child: AnimatedBuilder(
        animation: animation,
        builder: (context, child) {
          return Transform.translate(
            offset: Offset(animation.value, 0),
            child:
                // FadeTransition(opacity: animation,);
            Container(
              width: 100,
              height: 100,
              color: Colors.blue,
            ),
          );
        },
      ),
    ),
    floatingActionButton: FloatingActionButton(
      onPressed: () {
        controller.reverse(from: 0);
      },
      child: const Icon(Icons.play_arrow),
    ),
  );
}

@override
void dispose() {
  controller.dispose();
  super.dispose();
}
}

