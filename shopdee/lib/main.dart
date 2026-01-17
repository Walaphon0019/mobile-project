import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;
  int? _selected = 1; // 1 = ชาย, 2 = หญิง
  double _sliderValue = 75;
  bool _isOn = true;

  void _incrementCounter() {
    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below
      // so that the display can reflect the updated values. If we changed
      // _counter without calling setState(), then the build method would not be
      // called again, and so nothing would appear to happen.
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 101, 156, 227),
        title: Text(widget.title),
        centerTitle: true,
      ),
      body: Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: Column(
          // Column is also a layout widget. It takes a list of children and
          // arranges them vertically. By default, it sizes itself to fit its
          // children horizontally, and tries to be as tall as its parent.
          //
          // Column has various properties to control how it sizes itself and
          // how it positions its children. Here we use mainAxisAlignment to
          // center the children vertically; the main axis here is the vertical
          // axis because Columns are vertical (the cross axis would be
          // horizontal).
          //
          // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
          // action in the IDE, or press "p" in the console), to see the
          // wireframe for each widget.
          mainAxisAlignment: .center,
          children: <Widget>[
            CircleAvatar(
              radius: 30,
              backgroundImage: AssetImage('assets/profile.jpg'),
            ),

            // SizedBox(height: 16),

            // Badge(label: Text('5'), child: Icon(Icons.add_shopping_cart)),

            // SizedBox(height: 16),

            // ElevatedButton(onPressed: () {}, child: Text('Login')),

            // SizedBox(height: 16),

            // Card(
            //   elevation: 4,
            //   child: ListTile(
            //     leading: CircleAvatar(
            //       radius: 30,
            //       backgroundImage: AssetImage('assets/profile.jpg'),
            //     ),
            //     title: Text('Flutter Widget'),
            //     subtitle: Text('This is a card example'),
            //     trailing: Badge(label: Text('5'), child: Icon(Icons.mail_lock)),
            // ),
            // ),
            SizedBox(height: 16),

            CarouselSlider(
              items: [
                Image.asset('assets/image1.jpg'),
                Image.asset('assets/image2.jpg'),
                Image.asset('assets/image3.jpg'),
                Image.asset('assets/image4.jpg'),
              ],
              options: CarouselOptions(autoPlay: true, height: 200),
            ),

            //SizedBox(height: 16),

            //CheckboxListTile(
            // value: true,
            // onChanged: (bool? value) {},
            // title: Text('ยอมรับเงื่อนไขการใช้งาน'),
            // controlAffinity: ListTileControlAffinity.leading,
            //),

            //Chip(
            //label: Text('Flutter'),
            //avatar: CircleAvatar(child: Text('F')),
            //),
            //SizedBox(height: 16),

            //ElevatedButton(
            //onPressed: () async {
            //DateTime? date = await showDatePicker(
            //context: context,
            //initialDate: DateTime(2007),
            //firstDate: DateTime(1925),
            //lastDate: DateTime(2007, 12, 31),
            //);
            //},
            //child: Text('วันเกิด'),
            //),
            // SizedBox(height: 16),

            // ElevatedButton(
            //   onPressed: () async {
            //     bool result =
            //         await showDialog<bool>(
            //           context: context,
            //           builder: (context) => AlertDialog(
            //             title: const Text('Confirm'),
            //             content: const Text('Do you want to exit?'),
            //             actions: [
            //               TextButton(
            //                 onPressed: () => Navigator.pop(context, false),
            //                 child: const Text('Cancel'),
            //               ),
            //               TextButton(
            //                 onPressed: () => Navigator.pop(context, true),
            //                 child: const Text('OK'),
            //               ),
            //             ],
            //           ),
            //         ) ??
            //         false; // returns false if dialog dismissed
            //     print('User chose: $result');
            //   },
            //   child: const Text('Click Me'),
            // ),

            // SizedBox(height: 16),

            // Divider(
            //   color: const Color.fromARGB(255, 137, 9, 211),
            //   thickness: 1,
            // ),

            // SizedBox(height: 16),

            // Icon(
            //   Icons.history,
            //   color: const Color.fromARGB(255, 35, 10, 173),
            //   size: 40,
            // ),

            // SizedBox(height: 16),
            // Expanded(
            //   child: ListView(
            //     children: [
            //       Card(
            //         elevation: 4,
            //         child: ListTile(
            //           leading: CircleAvatar(
            //             radius: 30,
            //             backgroundImage: AssetImage('assets/profile.jpg'),
            //           ),
            //           title: Text('Flutter Widget'),
            //           subtitle: Text('This is a card example'),
            //           trailing: Badge(
            //             label: Text('5'),
            //             child: Icon(Icons.mail_lock),
            //           ),
            //         ),
            //       ),
            //     ],
            //   ),
            // ),

            // SizedBox(height: 16),

            // PopupMenuButton<String>(
            //   onSelected: (value) {},
            //   itemBuilder: (context) => [
            //     PopupMenuItem(value: 'Edit', child: Text('Edit')),
            //     PopupMenuItem(value: 'Delete', child: Text('Delete')),
            //   ],
            // ),

            // RadioGroup<int>(
            //   groupValue: _selected,
            //   onChanged: (int? value) {
            //     setState(() {
            //       _selected = value;
            //       print('Selected gender: $_selected');
            //     });
            //   },

            //   child: Row(
            //     mainAxisAlignment: MainAxisAlignment.center,
            //     children: <Widget>[
            //       Text('ชาย'),
            //       Radio<int>(value: 1),

            //       Text('หญิง'),
            //       Radio<int>(value: 2),
            //     ],
            //   ),
            // ),

            // TextField(
            //   decoration: InputDecoration(
            //     prefixIcon: Icon(Icons.search),
            //     hintText: 'Search...',
            //     border: OutlineInputBorder(),
            //   ),
            // ),

            // Container(
            //   width: 120,
            //   height: 100,
            //   decoration: BoxDecoration(
            //     color: const Color.fromARGB(255, 103, 17, 27),
            //     shape: BoxShape.rectangle,
            // ),
            // ),
            ElevatedButton(
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  builder: (context) => Container(
                    height: 200,
                    child: Center(child: Text('This is a bottom sheet')),
                  ),
                );
              },
              child: Text('Show Botom Sheet'),
            ),

            Slider(
              value: _sliderValue,
              min: 0,
              max: 100,
              onChanged: (value) {
                setState(() {
                  _sliderValue = value;
                  print('Slider value: $_sliderValue');
                });
              },
            ),

            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('ชำระเรียบร้อยแล้ว'),
                    duration: Duration(seconds: 3),
                  ),
                );
              },
              child: Text('Show SnackBar'),
            ),

            Switch(
              value: _isOn,
              onChanged: (value) {
                setState(() {
                  _isOn = value;
                  print('Switch is now: $_isOn');
                });
              },
            ),

            Tooltip(message: 'This is an info icon', child: Icon(Icons.info)),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'หน้าหลัก'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'ประวัติ'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'โปรไฟล์'),
        ],
      ),
    );
  }
}
