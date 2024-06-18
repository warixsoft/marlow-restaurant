import 'package:flutter/material.dart';
import 'package:marlow/config.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ReserveScreen extends StatefulWidget {
  const ReserveScreen({super.key});
  @override
  State<ReserveScreen> createState() => _ReserveScreenState();
}

class _ReserveScreenState extends State<ReserveScreen> {
  int party = 2;
  String? message;

  Future<void> submit() async {
    if (!supabaseConfigured) return;
    final user = Supabase.instance.client.auth.currentUser;
    if (user == null) return;
    final when = DateTime.now().add(const Duration(days: 2)).copyWith(hour: 19, minute: 30);
    try {
      await Supabase.instance.client.from('reservations').insert({
        'user_id': user.id,
        'party_size': party,
        'reserved_for': when.toUtc().toIso8601String(),
      });
      setState(() => message = 'Held ${when.day}/${when.month} at 19:30');
    } catch (e) {
      setState(() => message = e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reserve')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Text('Party size'),
          Slider(
            min: 1,
            max: 8,
            divisions: 7,
            value: party.toDouble(),
            label: '$party',
            onChanged: (v) => setState(() => party = v.round()),
          ),
          FilledButton(onPressed: submit, child: const Text('Hold a table in two nights')),
          if (message != null) Padding(padding: const EdgeInsets.only(top: 12), child: Text(message!)),
        ],
      ),
    );
  }
}
