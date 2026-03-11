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
      theme: ThemeData(scaffoldBackgroundColor: Colors.white),
      home: const TiendaInstrumentos(),
    );
  }
}

// Data Model for an instrument
class Instrument {
  final String imageUrl;
  final String nombre;
  final String precio;

  const Instrument({
    required this.imageUrl,
    required this.nombre,
    required this.precio,
  });
}

// Widget for a single instrument item in the grid
class InstrumentGridItem extends StatelessWidget {
  final String imageUrl;
  final String nombre;
  final String precio;

  const InstrumentGridItem({
    required this.imageUrl,
    required this.nombre,
    required this.precio,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black12, width: 1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8), // Match container's border radius
            child: Image.network(
              imageUrl,
              height: 90, // Fixed height for the image
              width: double.infinity, // Take full available width
              fit: BoxFit.cover, // Cover the box while maintaining aspect ratio
              errorBuilder: (BuildContext context, Object error, StackTrace? stackTrace) {
                return const Icon(Icons.broken_image, size: 50, color: Colors.grey); // Fallback icon
              },
            ),
          ),
          const SizedBox(height: 10),
          Text(
            nombre,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 5),
          Text(
            precio,
            style: const TextStyle(
              color: Colors.blue,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'ver más',
            style: TextStyle(
              color: Colors.grey,
              decoration: TextDecoration.underline,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

class TiendaInstrumentos extends StatelessWidget {
  const TiendaInstrumentos({super.key});

  // Data for the instrument grid, following data-driven UI principles
  static const List<Instrument> _instruments = <Instrument>[
    Instrument(
      imageUrl: 'https://raw.githubusercontent.com/AndressSandoval/imagenes/refs/heads/main/13301316_800.jpg',
      nombre: 'Guitarra electrica',
      precio: '\$12,500',
    ),
    Instrument(
      imageUrl: 'https://raw.githubusercontent.com/AndressSandoval/imagenes/refs/heads/main/bateria.jpg',
      nombre: 'Kit de bateria',
      precio: '\$8,300',
    ),
    Instrument(
      imageUrl: 'https://raw.githubusercontent.com/AndressSandoval/imagenes/refs/heads/main/capo.webp',
      nombre: 'Capotraste',
      precio: '\$15,000',
    ),
    Instrument(
      imageUrl: 'https://raw.githubusercontent.com/AndressSandoval/imagenes/refs/heads/main/bajo.jpg',
      nombre: 'Bajo Electrico',
      precio: '\$4,200',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF40E0D0), // Color Turquesa
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.white),
          onPressed: () {},
        ),
        title: const Text(
          'INSTRUMENTOS',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        actions: const [
          Icon(Icons.music_note, color: Colors.white),
          SizedBox(width: 8),
          Icon(Icons.music_video, color: Colors.white),
          SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Buscador Redondeado
              Container(
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(30),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: const TextField(
                  decoration: InputDecoration(
                    hintText: "Buscar instrumento...",
                    border: InputBorder.none,
                    icon: Icon(Icons.search, color: Colors.grey),
                    suffixIcon: Icon(Icons.grid_view, color: Colors.grey),
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // 2. Título MÁS VENDIDOS con línea turquesa
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'MÁS VENDIDOS',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    height: 5,
                    width: 150,
                    color: const Color(0xFF40E0D0),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // 3. Cuadrícula de Instrumentos
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 0.8, // Adjusted to better fit image and text
                children: _instruments
                    .map<Widget>((instrument) => InstrumentGridItem(
                          imageUrl: instrument.imageUrl,
                          nombre: instrument.nombre,
                          precio: instrument.precio,
                        ))
                    .toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}