import 'package:dermafaith_app/exports/app_exports.dart';
import 'package:firebase_database/firebase_database.dart';

class ProfileScreen extends StatefulWidget {
  final ValueChanged<int>? onSelectTab;
  const ProfileScreen({super.key, this.onSelectTab});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String nombreUsuario = 'Usuario Dermafaith';
  String edadUsuario = '20 años';
  String notaPerfil = 'Rutina diaria de cuidado de la piel';

  final TextEditingController _nombreControl = TextEditingController();
  final TextEditingController _edadControl = TextEditingController();
  final TextEditingController _notaControl = TextEditingController();

  final DatabaseReference _profileRef = FirebaseDatabase.instance.ref(
    'profile',
  );

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    try {
      final snapshot = await _profileRef.get();
      if (!mounted) return;

      if (snapshot.value is Map) {
        final data = Map<dynamic, dynamic>.from(snapshot.value as Map);
        setState(() {
          nombreUsuario = data['nombre']?.toString().trim().isNotEmpty == true
              ? data['nombre'].toString()
              : nombreUsuario;
          edadUsuario = data['edad']?.toString().trim().isNotEmpty == true
              ? data['edad'].toString()
              : edadUsuario;
          notaPerfil = data['notaPerfil']?.toString().trim().isNotEmpty == true
              ? data['notaPerfil'].toString()
              : notaPerfil;
        });
      }
    } catch (_) {
      // Mantiene los valores locales si ocurre un error de red o permisos
    }
  }

  @override
  void dispose() {
    _nombreControl.dispose();
    _edadControl.dispose();
    _notaControl.dispose();
    super.dispose();
  }

  void _editarPerfil() {
    _nombreControl.text = nombreUsuario;
    _edadControl.text = edadUsuario;
    _notaControl.text = notaPerfil;

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: DermafaithColorsApp.color3,
          title: const Text('Editar Perfil'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _nombreControl,
                decoration: const InputDecoration(labelText: 'Nombre'),
              ),
              TextField(
                controller: _edadControl,
                decoration: const InputDecoration(labelText: 'Edad'),
              ),
              TextField(
                controller: _notaControl,
                decoration: const InputDecoration(
                  labelText: 'Cuidado de la Piel',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: DermafaithColorsApp.color4,
                foregroundColor: DermafaithColorsApp.color5,
              ),
              onPressed: () {
                final nuevoNombre = _nombreControl.text.trim();
                final nuevaEdad = _edadControl.text.trim();
                final nuevaNota = _notaControl.text.trim();

                final nombreFinal = nuevoNombre.isNotEmpty
                    ? nuevoNombre
                    : nombreUsuario;
                final edadFinal = nuevaEdad.isNotEmpty
                    ? nuevaEdad
                    : edadUsuario;
                final notaFinal = nuevaNota.isNotEmpty ? nuevaNota : notaPerfil;

                final data = {
                  'nombre': nombreFinal,
                  'edad': edadFinal,
                  'notaPerfil': notaFinal,
                };

                setState(() {
                  nombreUsuario = nombreFinal;
                  edadUsuario = edadFinal;
                  notaPerfil = notaFinal;
                });

                Navigator.pop(dialogContext);

                _profileRef.set(data);
              },
              child: const Text(
                'Guardar',
                style: TextStyle(color: DermafaithColorsApp.color5),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DermafaithColorsApp.color3,
      appBar: DermafaithAppBar(onSelectTab: widget.onSelectTab),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Profile',
                    style: TextStyle(
                      fontSize: 24.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: DermafaithColorsApp.color4,
                      foregroundColor: DermafaithColorsApp.color5,
                    ),
                    onPressed: _editarPerfil,
                    icon: const Icon(
                      Icons.edit,
                      color: DermafaithColorsApp.color5,
                    ),
                    label: const Text(
                      'Edit',
                      style: TextStyle(color: DermafaithColorsApp.color5),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24.0),
              CircleAvatar(
                radius: 48.0,
                backgroundColor: DermafaithColorsApp.color4,
                child: Icon(
                  Icons.person,
                  size: 48.0,
                  color: DermafaithColorsApp.color5,
                ),
              ),
              const SizedBox(height: 16.0),
              Card(
                color: DermafaithColorsApp.color5,
                child: ListTile(
                  leading: const Icon(Icons.badge_outlined),
                  title: const Text('Nombre'),
                  subtitle: Text(nombreUsuario),
                ),
              ),
              const SizedBox(height: 8.0),
              Card(
                color: DermafaithColorsApp.color5,
                child: ListTile(
                  leading: const Icon(Icons.cake_outlined),
                  title: const Text('Edad'),
                  subtitle: Text(edadUsuario),
                ),
              ),
              const SizedBox(height: 8.0),
              Card(
                color: DermafaithColorsApp.color5,
                child: ListTile(
                  leading: const Icon(Icons.spa_outlined),
                  title: const Text('Cuidado de la Piel'),
                  subtitle: Text(notaPerfil),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
