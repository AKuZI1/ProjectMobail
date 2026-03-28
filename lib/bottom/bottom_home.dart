import 'package:flutter/material.dart';

class BottomHomePage extends StatefulWidget {
  const BottomHomePage({super.key});

  @override
  State<BottomHomePage> createState() => _BottomHomePageState();
}

class _BottomHomePageState extends State<BottomHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'images/poster.jpg',
              width: MediaQuery.of(context).size.width * 0.35,
              height: MediaQuery.of(context).size.height * 0.65,
            ),
            SizedBox(height: MediaQuery.of(context).size.height * 0.02),
            ElevatedButton(
              onPressed: () {},
              child: Text(
                'Смотреть',
                style: TextStyle(color: const Color.fromARGB(255, 51, 24, 98)),
              ),
              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(
                  const Color.fromARGB(255, 231, 191, 255),
                ),
              ),
            ),
            SizedBox(height: MediaQuery.of(context).size.height * 0.02),
            Container(
              width: MediaQuery.of(context).size.width * 0.9,
              alignment: Alignment.centerLeft,
              child: Text('Сейчас в топе', style: TextStyle(fontSize: 26)),
            ),
            SizedBox(height: MediaQuery.of(context).size.height * 0.02),
            Container(
              width: MediaQuery.of(context).size.width * 0.9,
              alignment: Alignment.center,
              child: Row(
                children: [
                  ElevatedButton(
                    onPressed: () {},
                    child: Text('Комедии'),
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(
                        const Color.fromARGB(249, 98, 41, 167),
                      ),
                      foregroundColor: WidgetStatePropertyAll(
                        Color.fromARGB(255, 255, 255, 255),
                      ),
                    ),
                  ),
                  SizedBox(width: MediaQuery.of(context).size.width * 0.03),
                  ElevatedButton(
                    onPressed: () {},
                    child: Text('Ужасы'),
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(
                        Color.fromARGB(255, 255, 255, 255),
                      ),
                      foregroundColor: WidgetStatePropertyAll(
                        const Color.fromARGB(249, 98, 41, 167),
                      ),
                    ),
                  ),
                  SizedBox(width: MediaQuery.of(context).size.width * 0.03),
                  ElevatedButton(
                    onPressed: () {},
                    child: Text('Драма'),
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(
                        Color.fromARGB(255, 255, 255, 255),
                      ),
                      foregroundColor: WidgetStatePropertyAll(
                        const Color.fromARGB(249, 98, 41, 167),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
