import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:marlow/config.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Map<String, dynamic>> rows = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    if (!supabaseConfigured) {
      setState(() => loading = false);
      return;
    }
    final user = Supabase.instance.client.auth.currentUser;
    if (user == null) return;
    final data = await Supabase.instance.client
        .from('reservations')
        .select()
        .eq('user_id', user.id)
        .eq('status', 'booked')
        .order('reserved_for');
    setState(() {
      rows = List<Map<String, dynamic>>.from(data);
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tonight')),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : rows.isEmpty
              ? const Center(child: Text('No sitting booked.'))
              : ListView(
                  children: [
                    for (final r in rows)
                      ListTile(
                        title: Text(
                          DateFormat('EEE d MMM HH:mm').format(
                            DateTime.parse(r['reserved_for'] as String).toLocal(),
                          ),
                        ),
                        subtitle: Text('Party of ${r['party_size']}'),
                      ),
                  ],
                ),
    );
  }
}
