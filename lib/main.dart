import 'package:flutter/material.dart';

void main() {
  runApp(const AppJoyeriaB());
}

class AppJoyeriaB extends StatelessWidget {
  const AppJoyeriaB({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Joyeria',
      home: Anillos(),
    );
  }
} //Fin Clase AppJoyeriaB

class Anillos extends StatelessWidget {
  Anillos({super.key});

  // Mover las listas de datos fuera del método build
  final List<String> titulos = [
    'Mi Perfil',
    'Mensajes',
    'Favoritos',
    'Cerrar Sesión'
  ];

  final List<IconData> iconos = [
    Icons.person_rounded,
    Icons.chat_bubble_rounded,
    Icons.favorite_rounded,
    Icons.logout_rounded
  ];

  final List<Color> colores = [
    Colors.blueAccent,
    Colors.purpleAccent,
    Colors.orangeAccent,
    Colors.redAccent
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Joyería El García',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 133, 0, 44),
        leading: const Icon(
          Icons.camera_alt,
          color: Colors.white,
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.edit, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20.0),
        itemCount: titulos.length, // Usar la longitud de la lista
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.only(bottom: 15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  spreadRadius: 2,
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: colores[index].withOpacity(0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(iconos[index], color: colores[index]),
              ),
              title: Text(
                titulos[index],
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Color(0xFF2D3142),
                ),
              ),
              trailing: const Icon(Icons.chevron_right, color: Colors.grey),
              onTap: () {
                // Acción funcional: Muestra un mensaje al tocar
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Abriendo ${titulos[index]}...'),
                    behavior: SnackBarBehavior.floating, // Corregido
                    backgroundColor: colores[index],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
} // Fin clase Anillos
