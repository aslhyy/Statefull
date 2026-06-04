import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const MenuPrincipal(),
    );
  }
}

class MenuPrincipal extends StatelessWidget {
  const MenuPrincipal({super.key});

  void abrirPantalla(BuildContext context, Widget pantalla) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => pantalla),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "StatefulWidget ADSO",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: ListView(
          children: [
            const Icon(
              Icons.flutter_dash,
              size: 90,
              color: Colors.indigo,
            ),

            const SizedBox(height: 15),

            const Center(
              child: Text(
                "Ejercicios StatefulWidget",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 20),

            Card(
              child: ListTile(
                leading: const Icon(Icons.plus_one),
                title: const Text("Ejercicio 1"),
                subtitle: const Text("Contador de puntos"),
                onTap: () {
                  abrirPantalla(
                    context,
                    const Ejercicio1Screen(),
                  );
                },
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.message),
                title: const Text("Ejercicio 2"),
                subtitle: const Text("Mensajes motivacionales"),
                onTap: () {
                  abrirPantalla(
                    context,
                    const Ejercicio2Screen(),
                  );
                },
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.palette),
                title: const Text("Ejercicio 3"),
                subtitle: const Text("Cambiar color de tarjeta"),
                onTap: () {
                  abrirPantalla(
                    context,
                    const Ejercicio3Screen(),
                  );
                },
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.info),
                title: const Text("Ejercicio 4"),
                subtitle: const Text("Mostrar información"),
                onTap: () {
                  abrirPantalla(
                    context,
                    const Ejercicio4Screen(),
                  );
                },
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.person),
                title: const Text("Ejercicio 5"),
                subtitle: const Text("Formulario"),
                onTap: () {
                  abrirPantalla(
                    context,
                    const Ejercicio5Screen(),
                  );
                },
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.check_box),
                title: const Text("Ejercicio 6"),
                subtitle: const Text("Confirmar asistencia"),
                onTap: () {
                  abrirPantalla(
                    context,
                    const Ejercicio6Screen(),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Ejercicio1Screen extends StatefulWidget {
  const Ejercicio1Screen({super.key});

  @override
  State<Ejercicio1Screen> createState() =>
      _Ejercicio1ScreenState();
}

class _Ejercicio1ScreenState
    extends State<Ejercicio1Screen> {

  int puntos = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Contador de puntos"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center,
          children: [

            const Icon(
              Icons.scoreboard,
              size: 90,
              color: Colors.blue,
            ),

            const SizedBox(height: 20),

            Text(
              "$puntos",
              style: const TextStyle(
                fontSize: 60,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  puntos++;
                });
              },
              child: const Text("Sumar"),
            ),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  puntos--;
                });
              },
              child: const Text("Restar"),
            ),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  puntos = 0;
                });
              },
              child: const Text("Reiniciar"),
            ),
          ],
        ),
      ),
    );
  }
}

class Ejercicio2Screen extends StatefulWidget {
  const Ejercicio2Screen({super.key});

  @override
  State<Ejercicio2Screen> createState() =>
      _Ejercicio2ScreenState();
}

class _Ejercicio2ScreenState
    extends State<Ejercicio2Screen> {

  List mensajes = [
    "Sigue practicando",
    "Vas muy bien",
    "No te rindas",
    "Cada error también enseña"
  ];

  int indice = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Mensajes motivacionales",
        ),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment:
                MainAxisAlignment.center,
            children: [

              const Icon(
                Icons.emoji_emotions,
                size: 90,
                color: Colors.green,
              ),

              const SizedBox(height: 25),

              Text(
                mensajes[indice],
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 25),

              ElevatedButton(
                onPressed: () {
                  setState(() {

                    indice++;

                    if (indice >=
                        mensajes.length) {
                      indice = 0;
                    }
                  });
                },
                child: const Text(
                  "Cambiar mensaje",
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Ejercicio3Screen extends StatefulWidget {
  const Ejercicio3Screen({super.key});

  @override
  State<Ejercicio3Screen> createState() =>
      _Ejercicio3ScreenState();
}

class _Ejercicio3ScreenState
    extends State<Ejercicio3Screen> {

  Color colorTarjeta = Colors.blue;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cambiar color"),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center,
          children: [

            Card(
              color: colorTarjeta,
              elevation: 8,
              child: const SizedBox(
                width: 250,
                height: 150,
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  colorTarjeta = Colors.blue;
                });
              },
              child: const Text("Azul"),
            ),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  colorTarjeta = Colors.green;
                });
              },
              child: const Text("Verde"),
            ),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  colorTarjeta = Colors.red;
                });
              },
              child: const Text("Rojo"),
            ),
          ],
        ),
      ),
    );
  }
}

class Ejercicio4Screen extends StatefulWidget {
  const Ejercicio4Screen({super.key});

  @override
  State<Ejercicio4Screen> createState() =>
      _Ejercicio4ScreenState();
}

class _Ejercicio4ScreenState
    extends State<Ejercicio4Screen> {

  bool mostrar = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("¿Qué es Flutter?"),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            const Icon(
              Icons.flutter_dash,
              size: 100,
              color: Colors.orange,
            ),

            const SizedBox(height: 20),

            const Text(
              "Flutter",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  mostrar = !mostrar;
                });
              },
              child: Text(
                mostrar
                    ? "Ocultar información"
                    : "Mostrar información",
              ),
            ),

            const SizedBox(height: 20),

            if (mostrar)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(15),
                  child: Text(
                    "Flutter es un framework desarrollado por Google para crear aplicaciones móviles, web y de escritorio utilizando el lenguaje Dart.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class Ejercicio5Screen extends StatefulWidget {
  const Ejercicio5Screen({super.key});

  @override
  State<Ejercicio5Screen> createState() =>
      _Ejercicio5ScreenState();
}

class _Ejercicio5ScreenState
    extends State<Ejercicio5Screen> {

  final nombreController = TextEditingController();
  final programaController = TextEditingController();
  final ciudadController = TextEditingController();

  String resultado = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Formulario"),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [

            const Icon(
              Icons.person,
              size: 90,
              color: Colors.teal,
            ),

            const SizedBox(height: 20),

            TextField(
              controller: nombreController,
              decoration: const InputDecoration(
                labelText: "Nombre",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: programaController,
              decoration: const InputDecoration(
                labelText: "Programa",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: ciudadController,
              decoration: const InputDecoration(
                labelText: "Ciudad",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  resultado =
                      "Hola, ${nombreController.text}. "
                      "Estudias ${programaController.text} "
                      "y vives en ${ciudadController.text}.";
                });
              },
              child: const Text("Mostrar información"),
            ),

            const SizedBox(height: 25),

            Text(
              resultado,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Ejercicio6Screen extends StatefulWidget {
  const Ejercicio6Screen({super.key});

  @override
  State<Ejercicio6Screen> createState() =>
      _Ejercicio6ScreenState();
}

class _Ejercicio6ScreenState
    extends State<Ejercicio6Screen> {

  bool asistencia = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Confirmar asistencia"),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment:
                MainAxisAlignment.center,
            children: [

              const Icon(
                Icons.fact_check,
                size: 90,
                color: Colors.red,
              ),

              const SizedBox(height: 20),

              CheckboxListTile(
                title: const Text(
                  "Confirmar asistencia",
                ),
                value: asistencia,
                onChanged: (value) {
                  setState(() {
                    asistencia = value!;
                  });
                },
              ),

              const SizedBox(height: 20),

              Text(
                asistencia
                    ? "Asistencia confirmada"
                    : "Asistencia pendiente",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: asistencia
                      ? Colors.green
                      : Colors.red,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
