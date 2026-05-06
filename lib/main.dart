import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class myForms {
  String? form1;
  String? form2;
  String? form3;
}



class _MyHomePageState extends State<MyHomePage> {

  final _myForm = GlobalKey<FormState>();
  late myForms myFormFields;

  @override
  void initState() {
    super.initState();
    myFormFields = myForms();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    // AppBar() lengkap; leading, title, 2 actions
      appBar: AppBar(
        leading: Builder(
          builder: (BuildContext context) {
            return IconButton(
              icon: const Icon(Icons.home),
              onPressed: () {},
            );
          },
        ),
        title: const Text('L200230183'),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          )
        ],
      ),
      body: Center(
        child: Container(
          width: MediaQuery.of(context).size.width,
          height: 500.0,
          decoration: BoxDecoration(
            color: const Color(0xff7c94b6),
          ),
           child: Column(
             children: <Widget>[
               RichText(
               text: TextSpan(
                 text: 'Hello ',
                 style: TextStyle(color: Colors.black, fontWeight: FontWeight.normal, fontSize: 30),
                 children: <TextSpan>[
                   TextSpan(text: 'bold', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                   TextSpan(text: ' world!', style: TextStyle(color: Colors.black, fontStyle: FontStyle.italic)),
                   ],
                 ),
               ),
               Expanded(
                 child: Form(
                   key: _myForm,
                   child: OrientationBuilder (
                     builder: (context, orientation) {
                       return GridView.count(
                         crossAxisCount: orientation == Orientation.portrait ? 2 : 4,
                         children: <Widget>[
                           TextFormField(
                           decoration: InputDecoration(
                             hintText: 'form 1',
                             labelText: 'form 1'
                           ),
                           validator: (value) {
                             if (value == null || value.isEmpty) {
                               return 'Tidak boleh kosong!';
                             };
                             return null;
                           },
                           onSaved: (value) => myFormFields.form1 = value,
                         ),
                         TextFormField(
                           decoration: InputDecoration(
                             hintText: 'form 2',
                             labelText: 'form 2'
                           ),
                           validator: (value) {
                           if (value == null || value.isEmpty) {
                               return 'Tidak boleh kosong!';
                               };
                             return null;
                           },
                           onSaved: (value) => myFormFields.form2 = value,
                         ),
                         TextFormField(
                           decoration: InputDecoration(
                             hintText: 'form 3',
                             labelText: 'form 3'
                           ),
                           validator: (value) {
                             if (value == null || value.isEmpty) {
                                 return 'Tidak boleh kosong!';
                               };
                             return null;
                           },
                           onSaved: (value) => myFormFields.form3 = value,
                         ),
                         TextFormField(
                           decoration: InputDecoration(
                             hintText: 'form 3',
                             labelText: 'form 3'
                           ),
                           validator: (value) {
                             if (value == null || value.isEmpty) {
                                 return 'Tidak boleh kosong!';
                               };
                             return null;
                           },
                           onSaved: (value) => myFormFields.form3 = value,
                         ),
                         ElevatedButton(
                           child: Text('Save'),
                           onPressed: () {
                             if (_myForm.currentState!.validate()) {
                               ScaffoldMessenger.of(context).showSnackBar(
                                 const SnackBar(content: Text('Berhasil!')),
                               );
                              }
                            },
                          )
                        ],
                      );
                    },
                  ),
                ),
              )
            ],
          )
        ),
      ),
    );
  }
}

