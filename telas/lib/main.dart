import 'package:flutter/material.dart';


void main (){
  runApp(Myapp());
}


class Myapp extends StatelessWidget{
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Tela1(),
    );
  }
}

class Tela1 extends StatelessWidget {
  const Tela1({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: MaterialApp(
        home: Scaffold(
          appBar: AppBar(title: Text('tela 1'),
          ),
        body:Center(
          child: 
            ElevatedButton(onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) {
                return Tela2();
              }));
            }, child: Text('ir tela 2')),
        ), 
        ),
      ),
    );
  }
}


class Tela2 extends StatelessWidget {
  const Tela2({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: MaterialApp(
        home: Scaffold(
          appBar: AppBar(title: Text('tela 2'), backgroundColor: Colors.red,),
          body: Center(
            child: ElevatedButton(onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) {
                return Tela1();
              }));
            }, child: Text('Ir para tela 1')),
          ),
        ),
      ),
    );
  }
}