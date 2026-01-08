import 'package:flutter/material.dart';

import 'home.dart';

void main() {
  runApp(MaterialApp(home: Home(), debugShowCheckedModeBanner:  false,));
}

class SandBoxImg extends StatelessWidget {
  const SandBoxImg({super.key});

  @override
  Widget build(BuildContext context) {
    return Image.asset('assets/img/coffee_bean.png');
  }
}

class SandBoxRow extends StatelessWidget {
  const SandBoxRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SandBox'),
        backgroundColor: Colors.grey,
      ),
      body: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 20,
            height: 100,
            color: Colors.red,
            child: Text('1'),
          ),
          Container(
            width: 20,
            height: 200,
            color: Colors.green,
            child: Text('2'),
          ),
          Container(
            width: 20,
            height: 300,
            color: Colors.blue,
            child: Text('3'),
          ),
        ],
      ),
    );
  }
}

class SandboxColumn extends StatelessWidget {
  const SandboxColumn({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SandBox'),
        backgroundColor: Colors.grey,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 100,
            height: 20,
            color: Colors.red,
            child: Text('1'),
          ),
          Container(
            width: 200,
            height: 20,
            color: Colors.green,
            child: Text('2'),
          ),
          Container(
            width: 300,
            height: 20,
            color: Colors.blue,
            child: Text('3'),
          ),
        ],
      ),
    );
  }
}