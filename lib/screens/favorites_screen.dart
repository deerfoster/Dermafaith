import 'package:dermafaith_app/exports/app_exports.dart';
import 'package:firebase_database/firebase_database.dart';

class FavoritesScreen extends StatefulWidget {
  final ValueChanged<int>? onSelectTab;
  const FavoritesScreen({super.key, this.onSelectTab});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final List _listaFavoritos = [];
  final TextEditingController _product = TextEditingController();
  final TextEditingController _category = TextEditingController();

  final DatabaseReference _favoritesRef = FirebaseDatabase.instance.ref(
    'favorites',
  );

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final snapshot = await _favoritesRef.get();
    if (!mounted) return;

    final loaded = [];
    if (snapshot.value is Map) {
      final root = Map<dynamic, dynamic>.from(snapshot.value as Map);
      root.forEach((key, value) {
        if (value is Map) {
          final item = Map<dynamic, dynamic>.from(value);
          loaded.add({
            'id': key.toString(),
            'nombre': item['nombre']?.toString() ?? '',
            'categoria': item['categoria']?.toString() ?? 'Cuidado facial',
          });
        }
      });
    }

    setState(() {
      _listaFavoritos
        ..clear()
        ..addAll(loaded);
    });
  }

  @override
  void dispose() {
    _product.dispose();
    _category.dispose();
    super.dispose();
  }

  void _mostrarDialogoAgregar() {
    _product.clear();
    _category.clear();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: DermafaithColorsApp.color3,
          title: const Text('Agregar favorito'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _product,
                decoration: const InputDecoration(
                  labelText: 'Nombre del producto',
                ),
              ),
              TextField(
                controller: _category,
                decoration: const InputDecoration(labelText: 'Categoría'),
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
                final nombre = _product.text.trim();
                final categoria = _category.text.trim();
                if (nombre.isEmpty) return;

                final categoriaFinal = categoria.isEmpty
                    ? 'Cuidado facial'
                    : categoria;
                final newRef = _favoritesRef.push();
                final newKey =
                    newRef.key ??
                    DateTime.now().millisecondsSinceEpoch.toString();

                final data = {'nombre': nombre, 'categoria': categoriaFinal};

                setState(() {
                  _listaFavoritos.add({
                    'id': newKey,
                    'nombre': nombre,
                    'categoria': categoriaFinal,
                  });
                });

                _product.clear();
                _category.clear();
                Navigator.pop(dialogContext);

                newRef.set(data);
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

  Future<void> _eliminarFavorito(int indice) async {
    final item = _listaFavoritos[indice];
    final id = item['id'];

    setState(() {
      _listaFavoritos.removeAt(indice);
    });

    if (id != null && id.isNotEmpty) {
      await _favoritesRef.child(id).remove();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DermafaithColorsApp.color3,
      appBar: DermafaithAppBar(onSelectTab: widget.onSelectTab),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Favorites',
                  style: TextStyle(fontSize: 24.0, fontWeight: FontWeight.bold),
                ),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: DermafaithColorsApp.color4,
                    foregroundColor: DermafaithColorsApp.color5,
                  ),
                  onPressed: _mostrarDialogoAgregar,
                  icon: const Icon(
                    Icons.add,
                    color: DermafaithColorsApp.color5,
                  ),
                  label: const Text(
                    'Add',
                    style: TextStyle(color: DermafaithColorsApp.color5),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12.0),
            Expanded(
              child: _listaFavoritos.isEmpty
                  ? const Center(child: Text('No hay productos favoritos aún'))
                  : ListView.builder(
                      itemCount: _listaFavoritos.length,
                      itemBuilder: (context, index) {
                        final item = _listaFavoritos[index];
                        return Card(
                          color: DermafaithColorsApp.color5,
                          child: ListTile(
                            title: Text(item['nombre'] ?? ''),
                            subtitle: Text(item['categoria'] ?? ''),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete_outline),
                              onPressed: () => _eliminarFavorito(index),
                            ),
                          ),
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
