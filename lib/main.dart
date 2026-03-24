import 'package:flutter/material.dart';

void main() {
  runApp(const UrbaAndFlowApp());
}

class UrbaAndFlowApp extends StatelessWidget {
  const UrbaAndFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Urba y Flow',
      theme: ThemeData(
        primaryColor: const Color(0xFF004691), // Azul Urba y Flow
        scaffoldBackgroundColor: const Color(0xFFF5F7FA),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF004691),
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
        useMaterial3: true,
      ),
      home: const PantallaInicio(),
    );
  }
}

class PantallaInicio extends StatelessWidget {
  const PantallaInicio({super.key});

  @override
  Widget build(BuildContext context) {
    // Lista de nombres y subtítulos para los 14 productos
    final List<String> titulos = [
      "AJ1 Retro", "Hoodie Flow", "Vans Old Skool", "Jogger Sport",
      "Gorra Snapback", "Mochila Tech", "Dunk Low", "Jacket Wind",
      "Chuck 70", "Cangurera", "Beanie Winter", "Socks Pack",
      "Cargo Pants", "T-Shirt Urba"
    ];
    final List<String> imagenes = [
      "https://raw.githubusercontent.com/JenniferSarabia/Imagenes-para-Flutter-6J-11-Febrero/refs/heads/main/1t.jpg",
      "https://raw.githubusercontent.com/JenniferSarabia/Imagenes-para-Flutter-6J-11-Febrero/refs/heads/main/2.jfif",
      "https://raw.githubusercontent.com/JenniferSarabia/Imagenes-para-Flutter-6J-11-Febrero/refs/heads/main/3t.jpg",
      "https://raw.githubusercontent.com/JenniferSarabia/Imagenes-para-Flutter-6J-11-Febrero/refs/heads/main/4t.jpg",
      "https://raw.githubusercontent.com/JenniferSarabia/Imagenes-para-Flutter-6J-11-Febrero/refs/heads/main/5t.png",
      "https://raw.githubusercontent.com/JenniferSarabia/Imagenes-para-Flutter-6J-11-Febrero/refs/heads/main/6t.jpg",
      "https://raw.githubusercontent.com/JenniferSarabia/Imagenes-para-Flutter-6J-11-Febrero/refs/heads/main/7t.jpg",
      "https://raw.githubusercontent.com/JenniferSarabia/Imagenes-para-Flutter-6J-11-Febrero/refs/heads/main/8t.jpg",
      "https://raw.githubusercontent.com/JenniferSarabia/Imagenes-para-Flutter-6J-11-Febrero/refs/heads/main/9t.jpg",
      "https://raw.githubusercontent.com/JenniferSarabia/Imagenes-para-Flutter-6J-11-Febrero/refs/heads/main/10t.jpg",
      "https://raw.githubusercontent.com/JenniferSarabia/Imagenes-para-Flutter-6J-11-Febrero/refs/heads/main/11t.jpg",
      "https://raw.githubusercontent.com/JenniferSarabia/Imagenes-para-Flutter-6J-11-Febrero/refs/heads/main/12t.jpg",
      "https://raw.githubusercontent.com/JenniferSarabia/Imagenes-para-Flutter-6J-11-Febrero/refs/heads/main/13t.jpg",
      "https://raw.githubusercontent.com/JenniferSarabia/Imagenes-para-Flutter-6J-11-Febrero/refs/heads/main/14t.jpg"
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("URBA Y FLOW"),
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              "CATÁLOGO DE INICIO",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF004691)),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // 2 Columnas
                crossAxisSpacing: 10,
                mainAxisSpacing: 15,
                childAspectRatio: 0.7, // Ajuste para que quepan las 3 filas de texto
              ),
              itemCount: 14, // 14 imágenes en total (7 filas)
              itemBuilder: (context, index) {
                return Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.black12),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 1. IMAGEN DESDE GITHUB (200x200 simulado por el aspect ratio)
                      Expanded(
                        child: ClipRRect(
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
                          child: Image.network(
                            imagenes[index],
                            fit: BoxFit.cover,
                            width: double.infinity,
                            // Imagen de respaldo si falla el link de GitHub
                            errorBuilder: (context, error, stackTrace) => 
                              const Center(child: Icon(Icons.image, size: 50, color: Colors.grey)),
                          ),
                        ),
                      ),
                      // 2. DETALLES (Tres filas: Titulo, Subtitulo, Estrellitas)
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // FILA 1: Título
                            Text(
                              titulos[index],
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 2),
                            // FILA 2: Subtítulo
                            const Text(
                              "Colección Urba 2026",
                              style: TextStyle(fontSize: 12, color: Colors.grey),
                              maxLines: 1,
                            ),
                            const SizedBox(height: 5),
                            // FILA 3: Estrellitas
                            const Row(
                              children: [
                                Icon(Icons.star, size: 14, color: Colors.amber),
                                Icon(Icons.star, size: 14, color: Colors.amber),
                                Icon(Icons.star, size: 14, color: Colors.amber),
                                Icon(Icons.star, size: 14, color: Colors.amber),
                                Icon(Icons.star_half, size: 14, color: Colors.amber),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
