import 'package:flutter/material.dart';

class Item {
  final String title;
  final String subtitle;
  Item({required this.title, required this.subtitle});
}

class Telaprincipal extends StatefulWidget {
   Telaprincipal({super.key});

  @override
  State<Telaprincipal> createState() => _TelaprincipalState();
}

class _TelaprincipalState extends State<Telaprincipal> {
  
final TextEditingController _titleCtrl = TextEditingController();
final TextEditingController _subtitleCtrl = TextEditingController();

final List<Item> _items = []; // nosso array

@override
void dispose() {
  _titleCtrl.dispose();
  _subtitleCtrl.dispose();
  super.dispose();
}

void _addItem() {
  final title = _titleCtrl.text.trim();
  final subtitle = _subtitleCtrl.text.trim();

  if (title.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("O título não pode ficar vazio!")),
    );
    return;
  }

  setState(() {
    _items.insert(0, Item(title: title, subtitle: subtitle));
    _titleCtrl.clear();
    _subtitleCtrl.clear();
  });

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(content: Text("Item adicionado")),
  );
}

void _removeItem(int index) {
  final removed = _items[index];

  setState(() => _items.removeAt(index));

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text('Item "${removed.title}" removido'),
      action: SnackBarAction(
        label: "DESFAZER",
        onPressed: () {
          setState(() => _items.insert(index, removed));
        },
      ),
    ),
  );
}

Widget _roundedInput(TextEditingController ctrl, String hint) {
  return TextField(
    controller: ctrl,
    decoration: InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: Colors.grey[50],
      contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
  );
}

Widget _buildBody() {
  return Center(
    child: Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Row(
        children: [
          _buildLeftPanel(),     // painel dos inputs
          _buildDivider(),       // divisor vertical
          Expanded(child: _buildList()), // lista à direita
        ],
      ),
    ),
  );
}

Widget _buildLeftPanel() {
  return Container(
    width: 220,
    padding: const EdgeInsets.all(20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _roundedInput(_titleCtrl, "First input"),
        const SizedBox(height: 12),
        _roundedInput(_subtitleCtrl, "Second input"),
        const SizedBox(height: 18),
        SizedBox(
          height: 48,
          child: ElevatedButton(
            onPressed: _addItem,
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            child: const Text("BUTTON"),
          ),
        ),
      ],
    ),
  );
}

Widget _buildDivider() {
  return Container(
    width: 1,
    height: 300,
    color: Colors.grey[300],
  );
}

Widget _buildList() {
  if (_items.isEmpty) {
    return const Center(child: Text("Nenhum item adicionado."));
  }

  return ListView.separated(
    itemCount: _items.length,
    separatorBuilder: (_, __) => Divider(color: Colors.grey[300], height: 24),
    itemBuilder: (context, index) {
      final item = _items[index];

      return Dismissible(
        key: ValueKey(item.hashCode ^ index),
        direction: DismissDirection.endToStart,
        background: Container(
          color: Colors.redAccent,
          padding: const EdgeInsets.only(right: 16),
          alignment: Alignment.centerRight,
          child: const Icon(Icons.delete, color: Colors.white),
        ),
        onDismissed: (_) => _removeItem(index),
        child: ListTile(
          title: Text(item.title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          subtitle: Text(item.subtitle),
          trailing: IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () => _removeItem(index),
          ),
        ),
      );
    },
  );
}

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(title: Text("Listinha")),
      body: _buildBody(),
    );
  }
}