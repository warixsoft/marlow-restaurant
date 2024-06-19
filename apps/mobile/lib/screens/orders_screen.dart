import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:marlow/config.dart';
import 'package:marlow/theme.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});
  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  List<Map<String, dynamic>> orders = [];

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    if (!supabaseConfigured) return;
    final user = Supabase.instance.client.auth.currentUser;
    if (user == null) return;
    final rows = await Supabase.instance.client
        .from('orders')
        .select()
        .eq('user_id', user.id)
        .order('created_at', ascending: false);
    setState(() => orders = List<Map<String, dynamic>>.from(rows));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Orders')),
      body: ListView(
        children: [
          for (final o in orders)
            ListTile(
              title: Text(DateFormat('d MMM HH:mm').format(DateTime.parse(o['created_at'] as String).toLocal())),
              trailing: Text('${o['status']}', style: const TextStyle(color: wine)),
            ),
        ],
      ),
    );
  }
}
