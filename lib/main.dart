import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: Compras()));
class Item { String nome; double preco; bool comprado = false; Item(this.nome, this.preco); }
class Compras extends StatefulWidget { const Compras({super.key});
  @override State<Compras> createState() => _ComprasState(); }
class _ComprasState extends State<Compras> {
  final itens = <Item>[Item('Arroz 5kg', 24.9), Item('Feijão 1kg', 8.5)];
  final nomeCtrl = TextEditingController(); final precoCtrl = TextEditingController();
  double get total => itens.fold(0, (s, i) => s + i.preco);
  @override Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text('Compras — R\$ ${total.toStringAsFixed(2)}')),
    body: ListView.builder(itemCount: itens.length, itemBuilder: (_, i) {
      final item = itens[i];
      return Dismissible(key: Key(item.nome + i.toString()),
        onDismissed: (_) => setState(() => itens.removeAt(i)),
        child: CheckboxListTile(value: item.comprado,
          title: Text(item.nome, style: TextStyle(decoration: item.comprado ? TextDecoration.lineThrough : null)),
          subtitle: Text('R\$ ${item.preco.toStringAsFixed(2)}'),
          onChanged: (v) => setState(() => item.comprado = v!)));
    }),
    floatingActionButton: FloatingActionButton(onPressed: () => showDialog(context: context, builder: (_) =>
      AlertDialog(title: const Text('Novo item'), content: Column(mainAxisSize: MainAxisSize.min, children: [
        TextField(controller: nomeCtrl, decoration: const InputDecoration(labelText: 'Nome')),
        TextField(controller: precoCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Preço')),
      ]), actions: [TextButton(onPressed: () { setState(() => itens.add(Item(nomeCtrl.text,
        double.tryParse(precoCtrl.text.replaceAll(',', '.')) ?? 0))); Navigator.pop(context); },
        child: const Text('Adicionar'))])), child: const Icon(Icons.add)));
}
