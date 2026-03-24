import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: LoginPage());
  }
}

//LOGIN

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController usuarioController = TextEditingController();
  TextEditingController senhaController = TextEditingController();

  bool ocultarSenha = true;

  void login() {
    String usuario = usuarioController.text;
    String senha = senhaController.text;

    if (usuario == "dnunez" || usuario == "DNUNEZ" && senha == "1980") {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => HomePage(usuario: usuario)),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Usuario o contraseña incorrectos")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("LOGIN DE USUARIO"),
        backgroundColor: const Color.fromARGB(255, 65, 59, 74),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                children: [
                  SizedBox(height: 30),
                  CircleAvatar(
                    radius: 30,
                    backgroundImage: NetworkImage(
                      "https://cdn-icons-png.flaticon.com/512/149/149071.png",
                    ),
                  ),
                  SizedBox(height: 30),
                  TextField(
                    controller: usuarioController,
                    decoration: InputDecoration(
                      labelText: "Usuario",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 30),
                  TextField(
                    controller: senhaController,
                    obscureText: ocultarSenha,
                    decoration: InputDecoration(
                      labelText: "Contraseña",
                      border: OutlineInputBorder(),
                      suffixIcon: IconButton(
                        icon: Icon(
                          ocultarSenha
                              ? Icons.visibility
                              : Icons.visibility_off,
                        ),
                        onPressed: () {
                          setState(() {
                            ocultarSenha = !ocultarSenha;
                          });
                        },
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                      onPressed: login, child: Text("Ingresar")),
                ],
              ),
            ),

            
            Text(
              "© 2026 Dino Núñez",
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}

// FORMULARIO
class HomePage extends StatefulWidget {
  final String usuario;

  HomePage({required this.usuario});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController nombre = TextEditingController();
  TextEditingController direccion = TextEditingController();
  TextEditingController curso = TextEditingController();
  TextEditingController ciudad = TextEditingController();
  TextEditingController pais = TextEditingController();

  void guardarDatos() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Datos guardados"),
          content: Text(
            "Nombre: ${nombre.text}\n"
            "Dirección: ${direccion.text}\n"
            "Curso: ${curso.text}\n"
            "Ciudad: ${ciudad.text}\n"
            "País: ${pais.text}",
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Cerrar"),
            ),
          ],
        );
      },
    );
  }

  void volver() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Registro de informaciones"),
        backgroundColor: const Color.fromARGB(255, 65, 59, 74),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Text(
                      "Bienvenido usuario: ${widget.usuario}",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: const Color.fromARGB(255, 22, 43, 119),
                      ),
                    ),
                    Text(
                      "Ingrese los datos para su registro:",
                      style: TextStyle(fontSize: 18),
                    ),
                    SizedBox(height: 20),
                    TextField(
                      controller: nombre,
                      decoration: InputDecoration(labelText: "Nombre"),
                    ),
                    TextField(
                      controller: direccion,
                      decoration: InputDecoration(labelText: "Dirección"),
                    ),
                    TextField(
                      controller: curso,
                      decoration: InputDecoration(labelText: "Curso"),
                    ),
                    TextField(
                      controller: ciudad,
                      decoration: InputDecoration(labelText: "Ciudad"),
                    ),
                    TextField(
                      controller: pais,
                      decoration: InputDecoration(labelText: "País"),
                    ),
                    SizedBox(height: 20),
                    ElevatedButton(
                        onPressed: guardarDatos, child: Text("Guardar")),
                    SizedBox(height: 10),
                    ElevatedButton(
                        onPressed: volver, child: Text("Volver")),
                  ],
                ),
              ),
            ),

            
            Text(
              "© 2026 Dino Núñez",
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}