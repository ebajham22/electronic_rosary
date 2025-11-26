import 'package:flutter/material.dart';

void main() {
  runApp(const TasbeehApp());
}

class TasbeehApp extends StatelessWidget {
  const TasbeehApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'المسبحة الإلكترونية',
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: const Color(0xFFF7F7F7),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF00695C),
          foregroundColor: Colors.white,
        ),
        textTheme: const TextTheme(
          displayLarge: TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
          bodyLarge: TextStyle(fontSize: 22),
        ),
      ),
      home: const TasbeehScreen(),
    );
  }
}

class TasbeehScreen extends StatefulWidget {
  const TasbeehScreen({super.key});

  @override
  State<TasbeehScreen> createState() => _TasbeehScreenState();
}

class _TasbeehScreenState extends State<TasbeehScreen> {
  int subhanAllahCount = 0;
  int alhamdulillahCount = 0;
  int allahuAkbarCount = 0;

  final List<Map<String, dynamic>> azkarList = [
    {'name': 'سبحان الله', 'color': Colors.teal},
    {'name': 'الحمد لله', 'color': Colors.indigo},
    {'name': 'الله أكبر', 'color': Colors.deepOrange},
  ];

  void incrementCount(String azkarName) {
    setState(() {
      if (azkarName == 'سبحان الله') {
        subhanAllahCount++;
      } else if (azkarName == 'الحمد لله') {
        alhamdulillahCount++;
      } else if (azkarName == 'الله أكبر') {
        allahuAkbarCount++;
      }
    });
  }

  void resetCount(String azkarName) {
    setState(() {
      if (azkarName == 'سبحان الله') {
        subhanAllahCount = 0;
      } else if (azkarName == 'الحمد لله') {
        alhamdulillahCount = 0;
      } else if (azkarName == 'الله أكبر') {
        allahuAkbarCount = 0;
      }
    });
  }

  Widget buildAzkarCounter(String azkarName, int count, MaterialColor color) {
    return Card(
        elevation: 5,
        margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              children: <Widget>[
              Text(
              azkarName,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w600,
                color: color,
              ),
              textDirection: TextDirection.rtl,
            ),
            const SizedBox(height: 15),
            Container(
              padding:
              const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                '$count',
                style: TextStyle(
                  fontSize: 55,
                  fontWeight: FontWeight.w900,
                  color: color.shade800,
                  fontFamily: 'RobotoMono',
                ),
              ),
            ),
            const SizedBox(height: 15),
            Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                ElevatedButton(
                onPressed: () => incrementCount(azkarName),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(
              horizontal: 40, vertical: 15),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10)),
          shadowColor: color.shade800,
          elevation: 5,
        ),
                  child: const Text('اضغط', style: TextStyle(fontSize: 22)),
                ),
                  TextButton(
                    onPressed: () => resetCount(azkarName),
                    style: TextButton.styleFrom(
                      foregroundColor: color,
                    ),
                    child: const Text('تصفير', style: TextStyle(fontSize: 18)),
                  ),
                ],
            )
              ],
            ),
        ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('المسبحة الإلكترونية',
            style: TextStyle(fontWeight: FontWeight.w700)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: azkarList.map((azkar) {
            int currentCount;
            if (azkar['name'] == 'سبحان الله') {
              currentCount = subhanAllahCount;
            } else if (azkar['name'] == 'الحمد لله') {
              currentCount = alhamdulillahCount;
            } else {
              currentCount = allahuAkbarCount;
            }
            return buildAzkarCounter(
              azkar['name'],
              currentCount,
              azkar['color'] as MaterialColor,
            );
          }).toList(),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          setState(() {
            subhanAllahCount = 0;
            alhamdulillahCount = 0;
            allahuAkbarCount = 0;
          });
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('تم تصفير جميع العدادات')),
          );
        },
        label: const Text('تصفير الكل', style: TextStyle(fontSize: 20)),
        icon: const Icon(Icons.delete_forever),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),
    );
  }
}