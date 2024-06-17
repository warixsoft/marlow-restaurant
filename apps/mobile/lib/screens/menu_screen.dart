import 'package:flutter/material.dart';
import 'package:marlow/config.dart';
import 'package:marlow/money.dart';
import 'package:marlow/theme.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});
  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  List<Map<String, dynamic>> items = [];

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    if (!supabaseConfigured) return;
    final rows = await Supabase.instance.client.from('menu_items').select().eq('available', true);
    setState(() => items = List<Map<String, dynamic>>.from(rows));
  }

  Future<void> add(String id) async {
    await Supabase.instance.client.rpc('place_order', params: {
      'item_ids': [id],
      'qtys': [1],
    });
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Sent to the kitchen')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Menu')),
      body: ListView(
        children: [
          for (final item in items)
            ListTile(
              title: Text(item['name'] as String? ?? ''),
              subtitle: Text(item['description'] as String? ?? ''),
              trailing: TextButton(
                onPressed: () => add(item['id'] as String),
                child: Text(formatCents(item['price_cents'] as int? ?? 0), style: const TextStyle(color: wine)),
              ),
            ),
        ],
      ),
    );
  }
}
