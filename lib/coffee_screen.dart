import 'package:flutter/material.dart';
import 'coffee_service.dart';

class CoffeeScreen extends StatefulWidget {
  const CoffeeScreen({super.key});

  @override
  State<CoffeeScreen> createState() => _CoffeeScreenState();
}

class _CoffeeScreenState extends State<CoffeeScreen> {
  String imagenCafe = '';
  bool cargando = false;

  @override
  void initState() {
    super.initState();
    _pedirCafe();
  }

  Future<void> _pedirCafe() async {
    setState(() => cargando = true);
    try {
      final url = await CoffeeService.obtenerCafe();
      setState(() {
        imagenCafe = url;
        cargando = false;
      });
    } catch (e) {
      setState(() => cargando = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No hay café... revisa tu internet 😢')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFECE0D1),
      appBar: AppBar(
        title: const Text('Hora del Café ☕'),
        centerTitle: true,
        backgroundColor: Colors.brown,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Card(
                elevation: 10,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (cargando)
                        const SizedBox(
                          height: 300,
                          width: 300,
                          child: Center(
                            child: CircularProgressIndicator(color: Colors.brown),
                          ),
                        )
                      else if (imagenCafe.isNotEmpty)
                        ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: Image.network(
                            imagenCafe,
                            height: 300,
                            fit: BoxFit.cover,
                          ),
                        )
                      else
                        const SizedBox(
                          height: 300,
                          child: Icon(Icons.coffee, size: 100, color: Colors.grey),
                        ),
                      
                      const SizedBox(height: 15),
                      Text(
                        'Tu dosis de cafeína',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.brown[800],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 40),

              ElevatedButton.icon(
                onPressed: _pedirCafe,
                icon: const Icon(Icons.refresh),
                label: const Text('Otro Café por favor'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.brown,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  textStyle: const TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}