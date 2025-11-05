import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  // ignore: no_logic_in_create_state
  State<MyApp> createState() {
    if (kDebugMode) {
      print('I\'m Create State');
    }
    return _MyAppState();
  }
}

class _MyAppState extends State<MyApp> {
  int currentIndex = 0;
  List<String>positiveMessages = ['Keep Going ', 'You Can Do It', 'You Are Great'];
  @override
  void initState() {
    print('I\'m init State');
    ShakeService.startListen();
    ShakeService.shakeEvent.listen(
      (shake) {
        if (currentIndex < positiveMessages.length - 1) {
          currentIndex++;
          setState(() {});
        } else {
          currentIndex = 0;
          setState(() {});
        }
      },
      onError: (error) {
        print('Error On Shake $error');
      },
    );
    super.initState();
  }

 

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Shake Test')),
        body: Center(
          child: Text(positiveMessages[currentIndex]),
        ),
      ),
    );
  }
}

class ShakeService {
  static final MethodChannel _methodChannel = MethodChannel('ShakeMethod');
  static final EventChannel _eventChannel = EventChannel('ShakeEvent');
  static Future<void> startListen() async {
    try {
      await _methodChannel.invokeMethod('StartListen');
    } on PlatformException catch (e) {
      if (kDebugMode) {
        print('error when start listen $e');
      }
    }
  }

  static Future<void> stopListen() async {
    try {
      await _methodChannel.invokeMethod('StopListen');
    } on PlatformException catch (e) {
      if (kDebugMode) {
        print('error when stop listen $e');
      }
    }
  }

  static Stream<dynamic> get shakeEvent =>
      _eventChannel.receiveBroadcastStream();
}
