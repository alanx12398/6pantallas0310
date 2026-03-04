import 'package:flutter/material.dart';

class RegisterScreen extends StatelessWidget {
  final _nombre = TextEditingController();
  final _apellido = TextEditingController();
  final _correo = TextEditingController();
  final _pass = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(elevation: 0, backgroundColor: Colors.white, iconTheme: IconThemeData(color: Colors.black)),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(30),
        child: Column(
          children: [
            Text('Registrarse', style: TextStyle(fontSize: 32)),
            SizedBox(height: 30),
            _input('nombre', _nombre),
            _input('apellido', _apellido),
            _input('correo', _correo),
            _input('contraseña', _pass, hide: true),
            SizedBox(height: 30),
            GestureDetector(
              onTap: () {
                if (_correo.text.contains('@')) {
                  Navigator.pop(context);
                  print("Cuenta creada para ${_nombre.text}");
                }
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                decoration: BoxDecoration(color: Color(0xFFA2CFFE), border: Border.all(width: 2)),
                child: Text('Crear cuenta', style: TextStyle(fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _input(String label, TextEditingController cont, {bool hide = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Container(
        decoration: BoxDecoration(border: Border.all(width: 2)),
        child: TextField(
          controller: cont,
          obscureText: hide,
          decoration: InputDecoration(hintText: label, contentPadding: EdgeInsets.all(10), border: InputBorder.none),
        ),
      ),
    );
  }
}