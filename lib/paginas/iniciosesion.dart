import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passController = TextEditingController();

  void _intentarLogin() {
    if (_emailController.text.isNotEmpty && _passController.text.isNotEmpty) {
      // On successful login, go to the main screen, replacing the login screen
      Navigator.pushReplacementNamed(context, '/inicio');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Por favor, llena todos los campos')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 40, vertical: 60),
        child: Column(
          children: [
            Text('Inicio de Sesión', style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
            SizedBox(height: 20),
            Container(
              height: 100, width: 100,
              decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(width: 2)),
              child: Icon(Icons.person, size: 60),
            ),
            SizedBox(height: 30),
            _customField('email', _emailController),
            SizedBox(height: 15),
            _customField('contraseña', _passController, isObscure: true),
            SizedBox(height: 10),
            Text('¿NO TIENES CUENTA?'),
            TextButton(
              onPressed: () => Navigator.pushNamed(context, '/registrarse'),
              child: Text('Regístrate', style: TextStyle(color: Colors.blue, decoration: TextDecoration.underline)),
            ),
            TextButton(
              onPressed: () => Navigator.pushNamed(context, '/cambiarcontra'),
              child: Text('cambiar contraseña', style: TextStyle(color: Colors.blue)),
            ),
            SizedBox(height: 20),
            _botonDibujado('CONTINUAR', Color(0xFFFCD1D1), _intentarLogin),
            SizedBox(height: 30),
            _ruedaColores(),
          ],
        ),
      ),
    );
  }

  Widget _customField(String hint, TextEditingController controller, {bool isObscure = false}) {
    return Container(
      decoration: BoxDecoration(border: Border.all(width: 2)),
      child: TextField(
        controller: controller,
        obscureText: isObscure,
        decoration: InputDecoration(hintText: hint, contentPadding: EdgeInsets.all(10), border: InputBorder.none),
      ),
    );
  }

  Widget _botonDibujado(String texto, Color color, VoidCallback accion) {
    return GestureDetector(
      onTap: accion,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 40, vertical: 12),
        decoration: BoxDecoration(color: color, border: Border.all(width: 2)),
        child: Text(texto, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _ruedaColores() {
    return Container(
      height: 80, width: 80,
      decoration: BoxDecoration(
        shape: BoxShape.circle, border: Border.all(width: 1),
        gradient: SweepGradient(colors: [Colors.red, Colors.orange, Colors.green, Colors.blue, Colors.purple, Colors.red]),
      ),
      child: Center(child: Text('?', style: TextStyle(fontSize: 20))),
    );
  }
}