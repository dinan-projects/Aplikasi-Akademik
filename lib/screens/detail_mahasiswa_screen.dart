import 'package:flutter/material.dart';

import '../models/mahasiswa.dart';

class DetailMahasiswaScreen extends StatelessWidget {
  final Mahasiswa mahasiswa;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const DetailMahasiswaScreen({
    super.key,
    required this.mahasiswa,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Mahasiswa')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Center(
            child: CircleAvatar(
              radius: 45,
              child: Icon(Icons.person, size: 55),
            ),
          ),
          const SizedBox(height: 20),
          Center(
            child: Text(
              mahasiswa.nama,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 20),
          _detail('NIM', mahasiswa.nim),
          _detail('Program Studi', mahasiswa.prodi),
          _detail('Semester', '${mahasiswa.semester}'),
          _detail('Email', mahasiswa.email),
          _detail('IPK', '${mahasiswa.ipk}'),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: () {
              Navigator.pop(context);
              onEdit();
            },
            icon: const Icon(Icons.edit),
            label: const Text('Edit Mahasiswa'),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: () {
              Navigator.pop(context);
              onDelete();
            },
            icon: const Icon(Icons.delete),
            label: const Text('Hapus Mahasiswa'),
          ),
        ],
      ),
    );
  }

  Widget _detail(String label, String value) {
    return Card(
      child: ListTile(title: Text(label), subtitle: Text(value)),
    );
  }
}
