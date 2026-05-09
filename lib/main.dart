import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Navegación Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}

// Pantalla 1: Login (no funcional)
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LOGIN'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.lock_outline,
              size: 80,
              color: Colors.blue,
            ),
            const SizedBox(height: 40),
            TextField(
              decoration: InputDecoration(
                labelText: 'Email',
                prefixIcon: const Icon(Icons.email),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Password',
                prefixIcon: const Icon(Icons.lock),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                // Navegar al menú principal
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const MenuScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                'LOGIN',
                style: TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Pantalla 2: Menú principal
class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MENU'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildMenuButton(
              context,
              title: 'Registrar Personas',
              icon: Icons.person_add,
              color: Colors.green,
              onTap: () {
                // Navegar al registro de personas
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const RegistroPersonasScreen()),
                );
              },
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: () {
                // Logout - volver al login
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                  (route) => false,
                );
              },
              icon: const Icon(Icons.logout),
              label: const Text('Logout'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuButton(
    BuildContext context, {
    required String title,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: color, width: 2),
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(width: 15),
            Text(
              title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Modelo de Persona
class Persona {
  final String nombre;
  final String email;
  final int edad;
  final String telefono;
  final String ciudad;

  Persona({
    required this.nombre,
    required this.email,
    required this.edad,
    required this.telefono,
    required this.ciudad,
  });
}

// Pantalla 3: Registro de Personas (no funcional)
class RegistroPersonasScreen extends StatefulWidget {
  const RegistroPersonasScreen({super.key});

  @override
  State<RegistroPersonasScreen> createState() => _RegistroPersonasScreenState();
}

class _RegistroPersonasScreenState extends State<RegistroPersonasScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nombreController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _edadController = TextEditingController();
  final TextEditingController _telefonoController = TextEditingController();
  final TextEditingController _ciudadController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('REGISTRO DE PERSONAS'),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildTextField(_nombreController, 'Nombre completo', Icons.person),
              const SizedBox(height: 15),
              _buildTextField(_emailController, 'Correo electrónico', Icons.email,
                  keyboardType: TextInputType.emailAddress),
              const SizedBox(height: 15),
              _buildTextField(_edadController, 'Edad', Icons.cake,
                  keyboardType: TextInputType.number),
              const SizedBox(height: 15),
              _buildTextField(_telefonoController, 'Teléfono', Icons.phone,
                  keyboardType: TextInputType.phone),
              const SizedBox(height: 15),
              _buildTextField(_ciudadController, 'Ciudad', Icons.location_city),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  // Solo navega a la lista, no guarda realmente
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const ListaPersonasScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'GUARDAR Y VER LISTA',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String label,
    IconData icon, {
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _emailController.dispose();
    _edadController.dispose();
    _telefonoController.dispose();
    _ciudadController.dispose();
    super.dispose();
  }
}

// Pantalla 4: Lista de personas (datos aleatorios)
class ListaPersonasScreen extends StatelessWidget {
  const ListaPersonasScreen({super.key});

  // Generar 5 personas con datos aleatorios
  List<Persona> _generarPersonas() {
    final List<String> nombres = [
      'Azañero Vidal', 'Carlos López', 'María Rodríguez', 'Juan Pérez', 
      'Laura Martínez', 'Pedro Sánchez', 'Sofía Fernández', 'Diego Gómez'
    ];
    final List<String> emails = [
      'vhap@email.com', 'carlos@email.com', 'maria@email.com', 'juan@email.com',
      'laura@email.com', 'pedro@email.com', 'sofia@email.com', 'diego@email.com'
    ];
    final List<int> edades = [21, 32, 28, 35, 41, 29, 33, 27];
    final List<String> telefonos = [
      '9684727535', '555-0102', '555-0103', '555-0104',
      '555-0105', '555-0106', '555-0107', '555-0108'
    ];
    final List<String> ciudades = [
      'Lima', 'Barcelona', 'Valencia', 'Sevilla',
      'Bilbao', 'Málaga', 'Zaragoza', 'Alicante'
    ];

    List<Persona> personas = [];
    for (int i = 0; i < 5; i++) {
      personas.add(Persona(
        nombre: nombres[i % nombres.length],
        email: emails[i % emails.length],
        edad: edades[i % edades.length],
        telefono: telefonos[i % telefonos.length],
        ciudad: ciudades[i % ciudades.length],
      ));
    }
    return personas;
  }

  @override
  Widget build(BuildContext context) {
    final List<Persona> personas = _generarPersonas();

    return Scaffold(
      appBar: AppBar(
        title: const Text('LISTA DE PERSONAS'),
        centerTitle: true,
        backgroundColor: Colors.orange,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: personas.length,
        itemBuilder: (context, index) {
          final persona = personas[index];
          return Card(
            elevation: 5,
            margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              leading: CircleAvatar(
                backgroundColor: Colors.orange.shade100,
                radius: 30,
                child: Text(
                  persona.nombre[0],
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
              title: Text(
                persona.nombre,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 5),
                  Text('📧 ${persona.email}'),
                  Text('📍 ${persona.ciudad}'),
                ],
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                // Navegar al perfil con los datos de la persona seleccionada
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PerfilScreen(persona: persona),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

// Pantalla 5: Perfil de persona (datos aleatorios)
class PerfilScreen extends StatelessWidget {
  final Persona persona;

  const PerfilScreen({super.key, required this.persona});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PERFIL'),
        centerTitle: true,
        backgroundColor: Colors.purple,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              height: 150,
              width: 150,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.purple.shade100,
                border: Border.all(color: Colors.purple, width: 3),
              ),
              child: Center(
                child: Text(
                  persona.nombre[0],
                  style: const TextStyle(fontSize: 60, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 30),
            _buildInfoCard(
              icon: Icons.person,
              label: 'Nombre completo',
              value: persona.nombre,
              color: Colors.blue,
            ),
            const SizedBox(height: 15),
            _buildInfoCard(
              icon: Icons.email,
              label: 'Correo electrónico',
              value: persona.email,
              color: Colors.red,
            ),
            const SizedBox(height: 15),
            _buildInfoCard(
              icon: Icons.cake,
              label: 'Edad',
              value: '${persona.edad} años',
              color: Colors.orange,
            ),
            const SizedBox(height: 15),
            _buildInfoCard(
              icon: Icons.phone,
              label: 'Teléfono',
              value: persona.telefono,
              color: Colors.green,
            ),
            const SizedBox(height: 15),
            _buildInfoCard(
              icon: Icons.location_city,
              label: 'Ciudad',
              value: persona.ciudad,
              color: Colors.purple,
            ),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              onPressed: () {
                // Logout - volver al login
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                  (route) => false,
                );
              },
              icon: const Icon(Icons.logout),
              label: const Text('CERRAR SESIÓN'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 30),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}