import 'package:dermafaith_app/exports/app_exports.dart';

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
              onPressed: () {
                final nombre = _product.text.trim();
                final categoria = _category.text.trim();
                if (nombre.isEmpty) return;

                setState(() {
                  _listaFavoritos.add({
                    'nombre': nombre,
                    'categoria': categoria.isEmpty
                        ? 'Cuidado facial'
                        : categoria,
                  });
                });
                Navigator.pop(dialogContext);
              },
              child: const Text('Guardar'),
            ),
          ],
        );
      },
    );
  }

  void _eliminarFavorito(int indice) {
    setState(() {
      _listaFavoritos.removeAt(indice);
    });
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
                  onPressed: _mostrarDialogoAgregar,
                  icon: const Icon(Icons.add),
                  label: const Text('Add'),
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
