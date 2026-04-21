import 'package:flutter/material.dart';
import 'profile_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  String _nombre   = '';
  String _email    = '';
  String _password = '';

  Map<String, String> _datos = {};

  bool _obscure   = true;
  bool _guardado  = false;

  void _guardar() { //validar el formulario y guardo los datos en el mapa
    if (!_formKey.currentState!.validate()) return;

    _formKey.currentState!.save(); //aqui ya valido los campos y lo asigno a las variales que tengo 

    // aqui Guardo los String, y se actualizan los nuevos valores del mapa y se muestran 
    setState(() {
      _datos = {
        'nombre'  : _nombre,
        'email'   : _email,
        'password': _password,
      };
      _guardado = true; // aqui lo marco como guardado
    });
// aqui ya yo confirmo que se guardan y se muestra que fue exitoso los datos guardados
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Datos guardados correctamente'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _limpiar() {
    _formKey.currentState?.reset();
    setState(() {
      _datos   = {};
      _guardado = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registro'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Limpiar',
            onPressed: _limpiar,
          ),
        ],
      ),

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: Colors.blueGrey),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 34,
                    backgroundColor: Colors.white24,
                    child: Text(
                      _nombre.isNotEmpty ? _nombre[0].toUpperCase() : '?',
                      style: const TextStyle(fontSize: 28, color: Colors.white),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _nombre.isNotEmpty ? _nombre : 'Sin nombre',
                    style: const TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),

            // aqui veo si ya se me guardaron los datos en profile y miro
            ListTile(
              leading: const Icon(Icons.person_outline),
              title: const Text('Ver perfil'),
              // Solo habilitado si ya hay datos guardados
              enabled: _guardado,
              onTap: _guardado
                  ? () {
                      Navigator.pop(context); // cierra el drawer
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ProfileScreen(datos: _datos),
                        ),
                      );
                    }
                  : null,
            ),

            const Divider(),

            ListTile(
              leading: const Icon(Icons.app_registration),
              title: const Text('Registro'),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),

      // ── Body ──────────────────────────────────────────────────────────────
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [

                      // Nombre — validar los datos, no vacío
                      TextFormField(
                        decoration: const InputDecoration(
                          labelText: 'Nombre',
                          prefixIcon: Icon(Icons.person_outline),
                        ),
                        validator: (v) =>
                            v!.trim().isEmpty ? 'El nombre es requerido' : null,
                        onSaved: (v) => _nombre = v!.trim(),
                      ),
                      const SizedBox(height: 12),

                      // Email aqui valido que el correo este bien con su @ y no este vacio
                      TextFormField(
                        decoration: const InputDecoration(
                          labelText: 'Email',
                          prefixIcon: Icon(Icons.email_outlined),
                        ),
                        keyboardType: TextInputType.emailAddress,
                        validator: (v) =>
                            !v!.contains('@') ? 'Email inválido' : null,
                        onSaved: (v) => _email = v!.trim(),
                      ),
                      const SizedBox(height: 12),

                      // Contraseña valido que tenga 6 caracteres 
                      TextFormField(
                        obscureText: _obscure,
                        decoration: InputDecoration(
                          labelText: 'Contraseña',
                          prefixIcon: const Icon(Icons.lock_outline),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscure ? Icons.visibility_off : Icons.visibility,
                            ),
                            onPressed: () =>
                                setState(() => _obscure = !_obscure),
                          ),
                        ),
                        validator: (v) =>
                            v!.length < 6 ? 'Mínimo 6 caracteres' : null,
                        onSaved: (v) => _password = v!,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              ElevatedButton.icon(
                icon: const Icon(Icons.save_alt),
                label: const Text('GUARDAR'),
                onPressed: _guardar,
              ),
            ],
          ),
        ),
      ),
    );
  }
}