import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
// aqui resivo los mapas  que se me guardan en el registroy los muestro ya
  final Map<String, String> datos;

  const ProfileScreen({super.key, required this.datos});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Perfil'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            
            CircleAvatar(
              radius: 40,
              backgroundColor: Colors.blueGrey.shade100,
              child: Text(
                datos['nombre']!.isNotEmpty
                    ? datos['nombre']![0].toUpperCase()
                    : '?',
                style: const TextStyle(
                  fontSize: 34,
                  color: Colors.blueGrey,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 24),

            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Column(
                  children: [
                    ...datos.entries.map(
                      (entry) => ListTile(
                        leading: _iconoPorClave(entry.key),
                        title: Text(
                          entry.key.toUpperCase(),
                          style: const TextStyle(
                            fontSize: 11,
                            color: Colors.grey,
                            letterSpacing: 1,
                          ),
                        ),
                        subtitle: Text(
                          // La contraseña se muestra oculta
                          entry.key == 'password'
                              ? '•' * entry.value.length
                              : entry.value,
                          style: const TextStyle(
                            fontSize: 15,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Icon _iconoPorClave(String clave) {
    switch (clave) {
      case 'nombre':
        return const Icon(Icons.person_outline);
      case 'email':
        return const Icon(Icons.email_outlined);
      case 'password':
        return const Icon(Icons.lock_outline);
      default:
        return const Icon(Icons.label_outline);
    }
  }
}