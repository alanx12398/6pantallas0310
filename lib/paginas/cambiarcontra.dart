import 'package:flutter/material.dart';

class ChangePasswordScreen extends StatefulWidget {
  @override
  _ChangePasswordScreenState createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final _p1 = TextEditingController();
  final _p2 = TextEditingController();

  void _guardar() {
    if (_p1.text == _p2.text && _p1.text.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('¡Contraseña cambiada!')));
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Las contraseñas no coinciden')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.all(30),
        child: Column(
          children: [
            SizedBox(height: 40),
            Align(alignment: Alignment.topLeft, child: BackButton()),
            Text('cambiar contraseña', style: TextStyle(fontSize: 25)),
            Text('?', style: TextStyle(fontSize: 80)),
            SizedBox(height: 20),
            _field('Nueva Contraseña', _p1),
            SizedBox(height: 15),
            _field('Confirmar Contraseña', _p2),
            SizedBox(height: 40),
            GestureDetector(
              onTap: _guardar,
              child: Container(
                width: double.infinity,
                alignment: Alignment.center,
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(color: Color(0xFFFCD1D1), border: Border.all(width: 2)),
                child: Text('Guardar', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _field(String h, TextEditingController c) {
    return Container(
      decoration: BoxDecoration(border: Border.all(width: 2)),
      child: TextField(controller: c, obscureText: true, decoration: InputDecoration(hintText: h, border: InputBorder.none, contentPadding: EdgeInsets.all(10))),
    );
  }
}