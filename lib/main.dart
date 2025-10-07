import 'package:flutter/material.dart';

void main() {
  runApp(MyWidget());
}

class MyWidget extends StatefulWidget {
  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  @override
  var leftnum = 1;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: const Color.fromARGB(255, 14, 106, 181),
        appBar: AppBar(backgroundColor: Colors.white, title: Text('fikra')),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              'try again ',
              style: TextStyle(
                fontSize: 42.0,
                color: const Color.fromARGB(255, 244, 244, 244),
                fontWeight: FontWeight.bold,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Row(
                children: [
                  Expanded(
                    child: TextButton(
                      child: Image.asset('images/image-$leftnum.png'),
                      onPressed: () {
                        setState(() {
                          leftnum = 7;
                        });
                      },
                    ),
                  ), //another way to load image
                  Expanded(
                    child: TextButton(
                      child: Image.asset('images/image-1.png'),
                      onPressed: () {
                        print('hhh');
                      },
                    ),
                  ), //another way to load image
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
