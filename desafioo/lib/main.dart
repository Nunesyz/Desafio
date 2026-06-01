import 'package:flutter/material.dart';
void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget{
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      title: 'Login',
      home: LoginScreen(),
    );
  }
}

class LoginScreen extends StatefulWidget{
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController senhaController = TextEditingController();
  String mensagem = '';
  bool sucesso = false;
  bool mostrarSenha = false;

  bool emailValido(String email){
  return email.contains('@') && email.contains('.');
}
  void fazerLogin(){
    String email = emailController.text;

    if (emailValido(email)) {
      setState((){
        mensagem = 'Login realizado com sucesso!';
        sucesso = true;
      });
    } else {
      setState((){
        mensagem = 'Digite um e-mail válido.';
        sucesso = false;
      });
    }
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: Text('Login'),
      ),
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Bem-vindo',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 32),
            TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                labelText: 'E-mail',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.email),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              controller: senhaController,
              obscureText: !mostrarSenha,
              decoration: InputDecoration(
                labelText: 'Senha',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.lock),
                suffixIcon: IconButton(
                  icon: Icon(
                    mostrarSenha ? Icons.visibility : Icons.visibility_off,
                  ),
                  onPressed: (){
                    setState((){
                      mostrarSenha = !mostrarSenha;
                    });
                  },
                ),
              ),
            ),
            SizedBox(height: 24),
            ElevatedButton(
              onPressed: fazerLogin,
              child: Text('Entrar'),
            ),
            SizedBox(height: 16),
            Text(
              mensagem,
              style: TextStyle(
                fontSize: 16,
                color: sucesso ? Colors.green : Colors.red,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
