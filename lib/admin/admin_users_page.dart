import 'package:flutter/material.dart';

import 'admin_store.dart';

class AdminUsersPage extends StatefulWidget {
  const AdminUsersPage({super.key});

  @override
  State<AdminUsersPage> createState() => _AdminUsersPageState();
}

class _AdminUsersPageState extends State<AdminUsersPage> {
  String _filter = 'Tous';

  @override
  Widget build(BuildContext context) {
    final users = AdminStore.instance.users;

    final filtered = users.where((u) {
      if (_filter == 'Tous') return true;
      return u.type == _filter;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin - Comptes créés'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: DropdownButtonFormField<String>(
                value: _filter,
                items: const [
                  DropdownMenuItem(value: 'Tous', child: Text('Tous')),
                  DropdownMenuItem(value: 'Collecteur', child: Text('Collecteur')),
                  DropdownMenuItem(value: 'Brigade Salubrité', child: Text('Brigade Salubrité')),
                ],
                onChanged: (v) {
                  if (v == null) return;
                  setState(() {
                    _filter = v;
                  });
                },
                decoration: const InputDecoration(
                  labelText: 'Filtrer',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            Expanded(
              child: filtered.isEmpty
                  ? const Center(child: Text('Aucun compte créé'))
                  : ListView.separated(
                      itemCount: filtered.length,
                      separatorBuilder: (_, __) => const Divider(height: 1),
                      itemBuilder: (context, index) {
                        final u = filtered[index];
                        return ListTile(
                          leading: CircleAvatar(
                            backgroundColor: Colors.green.shade100,
                            child: Icon(
                              u.type == 'Collecteur' ? Icons.local_shipping : Icons.shield,
                              color: Colors.green.shade800,
                            ),
                          ),
                          title: Text(u.name),
                          subtitle: Text('${u.type} • ${u.contact}'),
                          trailing: Text(
                            '${u.createdAt.day.toString().padLeft(2, '0')}/${u.createdAt.month.toString().padLeft(2, '0')}/${u.createdAt.year}',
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
