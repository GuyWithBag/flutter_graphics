import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:screenshot/screenshot.dart';

enum AspectRatioState { fiverr, ai, video }

class FrameScreen extends HookWidget {
  const FrameScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final screenshotController = useState(ScreenshotController());
    final aspectRatioState = useState(AspectRatioState.fiverr);

    double getRatio(AspectRatioState value) {
      if (value == AspectRatioState.fiverr) return 1.66 / 1;
      if (value == AspectRatioState.ai) return 1.62 / 1;
      return 16 / 9;
    }

    return Scaffold(
      backgroundColor: Colors.blue.shade300,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Screenshot(
              controller: screenshotController.value,
              child: AspectRatio(
                aspectRatio: getRatio(AspectRatioState.fiverr),
                child: Container(
                  color: Colors.grey.shade300,
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: AspectRatio(
                      aspectRatio: getRatio(AspectRatioState.fiverr),
                      child: Container(
                        decoration: ShapeDecoration(
                          shape: RoundedSuperellipseBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          // shadows: [
                          //   BoxShadow(
                          //     blurStyle: BlurStyle.normal,
                          //     blurRadius: 8,
                          //     color: Color.fromRGBO(0, 0, 0, 0.3),
                          //     offset: Offset.fromDirection(64, 8),
                          //   ),
                          // ],
                          color: Colors.white,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(50.0),
                          child: Center(
                            child: AspectRatio(
                              aspectRatio: getRatio(aspectRatioState.value),
                              child: Center(
                                child: Container(
                                  decoration: ShapeDecoration(
                                    shape: RoundedSuperellipseBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    shadows: [
                                      BoxShadow(
                                        blurStyle: BlurStyle.normal,
                                        blurRadius: 10,
                                        color: Color.fromRGBO(0, 0, 0, 0.3),
                                        offset: Offset.fromDirection(64, 8),
                                      ),
                                    ],
                                    color: Color.fromRGBO(0, 255, 0, 1),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    screenshotController.value.captureAndSave(
                      '/home/loejee/Downloads/',
                      fileName: 'frame_screen.png',
                    );
                  },
                  child: Text('Screenshot'),
                ),
                Text(aspectRatioState.value.name),
                IconButton.filled(
                  icon: Icon(Icons.arrow_back),
                  onPressed: () {
                    aspectRatioState.value =
                        AspectRatioState.values[aspectRatioState.value.index -
                            1 % AspectRatioState.values.length];
                  },
                ),
                IconButton.filled(
                  icon: Icon(Icons.arrow_forward),
                  onPressed: () {
                    aspectRatioState.value =
                        AspectRatioState.values[aspectRatioState.value.index +
                            1 % AspectRatioState.values.length];
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
