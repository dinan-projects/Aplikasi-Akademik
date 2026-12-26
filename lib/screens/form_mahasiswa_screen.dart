import 'package:flutter/material.dart';

import '../models/mahasiswa.dart';

class FormMahasiswaScreen extends StatefulWidget {
  final Mahasiswa? mahasiswaEdit;

  const FormMahasiswaScreen({super.key, this.mahasiswaEdit});

  @override
  State<FormMahasiswaScreen> createState() => _FormMahasiswaScreenState();
}

class _FormMahasiswaScreenState extends State<FormMahasiswaScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nama;
  late final TextEditingController _nim;
  late final TextEditingController _prodi;
  late final TextEditingController _semester;
  late final TextEditingController _email;
  late final TextEditingController _ipk;

  @override
  void initState() {
    super.initState();

    final m = widget.mahasiswaEdit;

    _nama = TextEditingController(text: m?.nama ?? '');
    _nim = TextEditingController(text: m?.nim ?? '');
    _prodi = TextEditingController(text: m?.prodi ?? '');
    _semester = TextEditingController(text: m?.semester.toString() ?? '');
    _email = TextEditingController(text: m?.email ?? '');
    _ipk = TextEditingController(text: m?.ipk.toString() ?? '');
  }

  @override
  void dispose() {
    _nama.dispose();
    _nim.dispose();
    _prodi.dispose();
    _semester.dispose();
    _email.dispose();
    _ipk.dispose();
    super.dispose();
  }

  void _simpan() {
    if (!_formKey.currentState!.validate()) return;

    final mahasiswa = Mahasiswa(
      id: widget.mahasiswaEdit?.id,
      nama: _nama.text.trim(),
      nim: _nim.text.trim(),
      prodi: _prodi.text.trim(),
      semester: int.parse(_semester.text.trim()),
      email: _email.text.trim(),
      ipk: double.parse(_ipk.text.trim().replaceAll(',', '.')),
    );

    Navigator.pop(context, mahasiswa);
  }

  Widget _input(
    String label,
    TextEditingController controller, {
    TextInputType keyboard = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboard,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        validator: (String? value) {
          if (value == null || value.trim().isEmpty) {
            return '$label wajib diisi';
          }

          if (validator != null) {
            return validator(value);
          }

          return null;
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.mahasiswaEdit == null ? 'Tambah Mahasiswa' : 'Edit Mahasiswa',
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _input('Nama', _nama),
            _input('NIM', _nim),
            _input('Program Studi', _prodi),
            _input(
              'Semester',
              _semester,
              keyboard: TextInputType.number,
              validator: (String? value) {
                final n = int.tryParse(value ?? '');

                if (n == null || n < 1) {
                  return 'Semester tidak valid';
                }

                return null;
              },
            ),
            _input('Email', _email),
            _input(
              'IPK',
              _ipk,
              keyboard: const TextInputType.numberWithOptions(decimal: true),
              validator: (String? value) {
                final n = double.tryParse((value ?? '').replaceAll(',', '.'));

                if (n == null || !n.isFinite || n < 0 || n > 4) {
                  return 'IPK harus antara 0 dan 4';
                }

                return null;
              },
            ),
            FilledButton.icon(
              onPressed: _simpan,
              icon: const Icon(Icons.save),
              label: const Text('Simpan Mahasiswa'),
            ),
          ],
        ),
      ),
    );
  }
}
