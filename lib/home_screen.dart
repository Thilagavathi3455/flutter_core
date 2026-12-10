import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  Future<String> fetchName() async {
    await Future.delayed(const Duration(seconds: 1));
    return 'Ravi';
  }

  Stream<int> counter() async* {
    for (var i = 1; i <= 3; i++) {
      await Future.delayed(const Duration(seconds: 1));
      yield i;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Home Screen"),
        centerTitle: true,
      ),
      body: StreamBuilder(
        stream: counter(),
        builder: (builder, snap) {
          return Center(child: Text("${snap.data}"));
        },
      ),
    );
  }
}
