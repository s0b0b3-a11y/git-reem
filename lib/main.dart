import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'السبحة الإلكترونية',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        useMaterial3: true,
      ),
      home: const TasbeehHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class TasbeehHomePage extends StatefulWidget {
  const TasbeehHomePage({super.key});

  @override
  State<TasbeehHomePage> createState() => _TasbeehHomePageState();
}

class _TasbeehHomePageState extends State<TasbeehHomePage> {
  int _subhanAllahCounter = 0;
  int _alhamdulillahCounter = 0;
  int _allahuAkbarCounter = 0;

  String _currentDhikr = ' ذكر الله';

  void _updateDhikr(String dhikr) {
    setState(() {
      _currentDhikr = dhikr;
    });
  }

  void _incrementCounter(String dhikr) {
    setState(() {
      _updateDhikr(dhikr);
      if (dhikr == 'سبحان الله') {
        _subhanAllahCounter++;
      } else if (dhikr == 'الحمد لله') {
        _alhamdulillahCounter++;
      } else if (dhikr == 'الله أكبر') {
        _allahuAkbarCounter++;
      }
    });
  }

  int _getCurrentCounter() {
    if (_currentDhikr == 'سبحان الله') {
      return _subhanAllahCounter;
    } else if (_currentDhikr == 'الحمد لله') {
      return _alhamdulillahCounter;
    } else if (_currentDhikr == 'الله أكبر') {
      return _allahuAkbarCounter;
    }
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        title: const Text(
          'السبحة الإلكترونية',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Container(
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: Colors.teal.shade50,
                borderRadius: BorderRadius.circular(10.0),
                border: Border.all(color: Colors.teal, width: 2),
              ),
              child: Text(
                '$_currentDhikr: ${_getCurrentCounter()}',
                style: const TextStyle(fontSize: 28.0, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: <Widget>[
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => _incrementCounter('سبحان الله'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      padding: const EdgeInsets.all(16.0),
                    ),
                    child: const Text('سبحان الله', style: TextStyle(color: Colors.white, fontSize: 18)),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => _incrementCounter('الحمد لله'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      padding: const EdgeInsets.all(16.0),
                    ),
                    child: const Text('الحمد لله', style: TextStyle(color: Colors.white, fontSize: 18)),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => _incrementCounter('الله أكبر'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      padding: const EdgeInsets.all(16.0),
                    ),
                    child: const Text('الله أكبر', style: TextStyle(color: Colors.white, fontSize: 18)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}