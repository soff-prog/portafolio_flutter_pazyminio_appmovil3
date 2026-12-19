
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MiAplicacion());
}

class MiAplicacion extends StatelessWidget {
  const MiAplicacion({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ejercicios de Programación',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const PantallaPrincipal(),
    );
  }
}

class PantallaPrincipal extends StatefulWidget {
  const PantallaPrincipal({super.key});

  @override
  State<PantallaPrincipal> createState() => _PantallaPrincipalState();
}

class _PantallaPrincipalState extends State<PantallaPrincipal> {
  int paginaSeleccionada = 0;

  final List<Widget> paginas = [
    const Inicio(),
    const PresionArterial(),
    const EnergiaCinetica(),
    const Videojuegos(),
  ];

  final List<String> titulos = [
    'Inicio',
    'Presión arterial media',
    'Energía cinética',
    'Videojuegos',
  ];

  void mostrarInformacion() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Ejercicios de Programación'),
          content: const Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Programador: Juan Paz'),
              SizedBox(height: 10),
              Text('Carrera: Desarrollo de Software'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cerrar'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(titulos[paginaSeleccionada]),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: mostrarInformacion,
            icon: const Icon(Icons.info_outline),
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.indigo,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Icon(
                    Icons.school,
                    color: Colors.white,
                    size: 45,
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Menú de ejercicios',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 21,
                    ),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Inicio'),
              selected: paginaSeleccionada == 0,
              onTap: () {
                setState(() {
                  paginaSeleccionada = 0;
                });
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.favorite),
              title: const Text('Presión arterial media'),
              selected: paginaSeleccionada == 1,
              onTap: () {
                setState(() {
                  paginaSeleccionada = 1;
                });
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.speed),
              title: const Text('Energía cinética'),
              selected: paginaSeleccionada == 2,
              onTap: () {
                setState(() {
                  paginaSeleccionada = 2;
                });
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.videogame_asset),
              title: const Text('Videojuegos'),
              selected: paginaSeleccionada == 3,
              onTap: () {
                setState(() {
                  paginaSeleccionada = 3;
                });
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
      body: paginas[paginaSeleccionada],
    );
  }
}

class Inicio extends StatelessWidget {
  const Inicio({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Ejercicios de Programación',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Colors.indigo,
              ),
            ),
            const SizedBox(height: 20),
            Image.asset(
              './assets/portada.png',
              height: 250,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 20),
            const Text(
              'Bienvenido a los ejercicios de Desarrollo de Software.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 17),
            ),
            const SizedBox(height: 15),
            const Text(
              'Selecciona una opción en el menú lateral para ingresar a cada ejercicio.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15),
            ),
          ],
        ),
      ),
    );
  }
}

class PresionArterial extends StatefulWidget {
  const PresionArterial({super.key});

  @override
  State<PresionArterial> createState() => _PresionArterialState();
}

class _PresionArterialState extends State<PresionArterial> {
  final TextEditingController sistolicaController = TextEditingController();
  final TextEditingController diastolicaController = TextEditingController();

  String resultado = '';

  void calcularPAM() {
    double? sistolica = double.tryParse(sistolicaController.text);
    double? diastolica = double.tryParse(diastolicaController.text);

    if (sistolica == null || diastolica == null) {
      mostrarAlerta('Ingrese valores numéricos válidos.');
      return;
    }

    if (sistolica < diastolica) {
      mostrarAlerta('Error: valores inválidos.');
      return;
    }

    double pam = diastolica + (sistolica - diastolica) / 3;

    setState(() {
      resultado = 'Presión arterial media: ${pam.toStringAsFixed(2)} mmHg';
    });
  }

  void mostrarAlerta(String mensaje) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Aviso'),
          content: Text(mensaje),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Aceptar'),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    sistolicaController.dispose();
    diastolicaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const Icon(
            Icons.favorite,
            size: 70,
            color: Colors.red,
          ),
          const SizedBox(height: 15),
          const Text(
            'Presión arterial media (PAM)',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 25),
          TextField(
            controller: sistolicaController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'Presión sistólica (mmHg)',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.monitor_heart),
            ),
          ),
          const SizedBox(height: 15),
          TextField(
            controller: diastolicaController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'Presión diastólica (mmHg)',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.monitor_heart_outlined),
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: calcularPAM,
            child: const Text('Calcular PAM'),
          ),
          const SizedBox(height: 20),
          Text(
            resultado,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.indigo,
            ),
          ),
        ],
      ),
    );
  }
}

class EnergiaCinetica extends StatefulWidget {
  const EnergiaCinetica({super.key});

  @override
  State<EnergiaCinetica> createState() => _EnergiaCineticaState();
}

class _EnergiaCineticaState extends State<EnergiaCinetica> {
  final TextEditingController masaController = TextEditingController();
  final TextEditingController velocidadController = TextEditingController();

  String resultado = '';

  void calcularEnergia() {
    double? masa = double.tryParse(masaController.text);
    double? velocidad = double.tryParse(velocidadController.text);

    if (masa == null || velocidad == null) {
      mostrarAlerta('Ingrese valores numéricos válidos.');
      return;
    }

    if (masa <= 0 || velocidad < 0) {
      mostrarAlerta('Ingrese valores válidos para la masa y la velocidad.');
      return;
    }

    if (velocidad == 0) {
      mostrarAlerta('El objeto está en reposo (energía = 0).');
      setState(() {
        resultado = 'Energía cinética: 0 J';
      });
      return;
    }

    double energia = 0.5 * masa * velocidad * velocidad;

    setState(() {
      resultado = 'Energía cinética: ${energia.toStringAsFixed(2)} J';
    });
  }

  void mostrarAlerta(String mensaje) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Aviso'),
          content: Text(mensaje),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Aceptar'),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    masaController.dispose();
    velocidadController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const Icon(
            Icons.speed,
            size: 70,
            color: Colors.indigo,
          ),
          const SizedBox(height: 15),
          const Text(
            'Cálculo de energía cinética',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 25),
          TextField(
            controller: masaController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'Masa (kg)',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.fitness_center),
            ),
          ),
          const SizedBox(height: 15),
          TextField(
            controller: velocidadController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'Velocidad (m/s)',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.speed),
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: calcularEnergia,
            child: const Text('Calcular energía'),
          ),
          const SizedBox(height: 20),
          Text(
            resultado,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.indigo,
            ),
          ),
        ],
      ),
    );
  }
}

class Videojuegos extends StatefulWidget {
  const Videojuegos({super.key});

  @override
  State<Videojuegos> createState() => _VideojuegosState();
}

class _VideojuegosState extends State<Videojuegos> {
  late Future<List<dynamic>> videojuegosFuture;

  final String url =
      'https://jritsqmet.github.io/web-api/videojuegos.json';

  @override
  void initState() {
    super.initState();
    videojuegosFuture = obtenerVideojuegos();
  }

  Future<List<dynamic>> obtenerVideojuegos() async {
    final respuesta = await http.get(Uri.parse(url));

    if (respuesta.statusCode == 200) {
      final datos = jsonDecode(respuesta.body);
      return datos['videojuegos'];
    } else {
      throw Exception('No se pudieron cargar los videojuegos.');
    }
  }

  void recargar() {
    setState(() {
      videojuegosFuture = obtenerVideojuegos();
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<dynamic>>(
      future: videojuegosFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (snapshot.hasError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Error al cargar los videojuegos.'),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: recargar,
                  child: const Text('Volver a intentar'),
                ),
              ],
            ),
          );
        }

        final videojuegos = snapshot.data ?? [];

        if (videojuegos.isEmpty) {
          return const Center(
            child: Text('No hay videojuegos disponibles.'),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: videojuegos.length,
          itemBuilder: (context, index) {
            final juego = videojuegos[index];

            final plataformas =
                (juego['plataforma'] as List).join(', ');

            final generos =
                (juego['genero'] as List).join(', ');

            return Card(
              margin: const EdgeInsets.only(bottom: 15),
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        juego['imagen'] ?? '',
                        height: 180,
                        width: double.infinity,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            height: 180,
                            width: double.infinity,
                            color: Colors.grey.shade300,
                            child: const Icon(
                              Icons.videogame_asset,
                              size: 60,
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      juego['titulo'] ?? 'Sin título',
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Desarrollador: ${juego['desarrollador'] ?? 'No disponible'}',
                    ),
                    Text('Plataforma: $plataformas'),
                    Text('Género: $generos'),
                    Text('Precio: \$${juego['precio'] ?? 'No disponible'}'),
                    Text(
                      'Lanzamiento: ${juego['lanzamiento'] ?? 'No disponible'}',
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
