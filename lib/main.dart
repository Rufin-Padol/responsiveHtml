import 'package:flutter/material.dart';
 

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: PageFormulaire(title: 'Flutter Demo Home Page'),
    );
  }
} 

class PageFormulaire extends StatefulWidget {
  PageFormulaire({Key? key, required this.title}) : super(key: key);

  final String title;

  @override
  State<PageFormulaire> createState() => _PageFormulaireState();

}

  class  _PageFormulaireState  extends  State<PageFormulaire>  {
     final _formKey = GlobalKey<FormState>();
     String email = '';
     String pwd = '';
     
      @override
      Widget build(BuildContext context) {
        return Scaffold(
          appBar: AppBar(
            title: Text(widget.title),
          ),
          body: Form(
            key: _formKey,
            child: Column(
               children : [
                    TextFormField(
                      decoration: InputDecoration(
                        labelText: 'Email',
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty ) {
                          return 'Please enter your email';
                        }

                        if (  value.contains('@') == false) {
                          return 'Please enter your email';
                        }
                        return null;
                      },

                      onChanged: (value) => setState(() => email = value),  
                    ),

                    TextFormField(
                        decoration: InputDecoration(
                          labelText: 'Password',
                        ),
                        obscureText: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your password';
                          }
                          if (value.length < 6) {
                            return 'Password must be at least 6 characters long';
                          }
                          return null;
                        },

                        onChanged: (value) => setState(() => pwd = value),
                    ),

                    ElevatedButton(onPressed: (){
                      if (_formKey.currentState!.validate()) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Processing Data ${email}  ${pwd}')),
                        );
                      }
                    }, child: Text("Amour"))

                  ]
            ),
            

          ),
        );
      }

  }