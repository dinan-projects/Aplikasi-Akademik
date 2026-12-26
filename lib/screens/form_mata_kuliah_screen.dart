import 'package:flutter/material.dart';

import '../models/mata_kuliah.dart';

class FormMataKuliahScreen extends StatefulWidget {
  final MataKuliah? mataKuliahEdit;

  const FormMataKuliahScreen({super.key, this.mataKuliahEdit});

  @override
  State<FormMataKuliahScreen> createState() => _FormMataKuliahScreenState();
}

class _FormMataKuliahScreenState extends State<FormMataKuliahScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _kode;
  late final TextEditingController _nama;
  late final TextEditingController _sks;
  late final TextEditingController _semester;
  late final TextEditingController _dosen;

  @override
  void initState() {
    super.initState();

    final mk = widget.mataKuliahEdit;

    _kode = TextEditingController(text: mk?.kode ?? '');
    _nama = TextEditingController(text: mk?.namaMk ?? '');
    _sks = TextEditingController(text: mk?.sks.toString() ?? '');
    _semester = TextEditingController(text: mk?.semester.toString() ?? '');
    _dosen = TextEditingController(text: mk?.dosenPengampu ?? '');
  }

  @override
  void dispose() {
    _kode.dispose();
    _nama.dispose();
    _sks.dispose();
    _semester.dispose();
    _dosen.dispose();
    super.dispose();
  }

  void _simpan() {
    if (!_formKey.currentState!.validate()) return;

    final mk = MataKuliah(
      id: widget.mataKuliahEdit?.id ?? 0,
      kode: _kode.text.trim(),
      namaMk: _nama.text.trim(),
      sks: int.parse(_sks.text.trim()),
      semester: int.parse(_semester.text.trim()),
      dosenPengampu: _dosen.text.trim(),
    );

    Navigator.pop(context, mk);
  }

  Widget _input(
    String label,
    TextEditingController controller, {
    bool angka = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: controller,
        keyboardType: angka ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return '$label wajib diisi';
          }

          if (angka) {
            final n = int.tryParse(value.trim());
            if (n == null || n < 1) {
              return '$label harus berupa angka positif';
            }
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
          widget.mataKuliahEdit == null
              ? 'Tambah Mata Kuliah'
              : 'Edit Mata Kuliah',
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _input('Kode Mata Kuliah', _kode),
            _input('Nama Mata Kuliah', _nama),
            _input('SKS', _sks, angka: true),
            _input('Semester', _semester, angka: true),
            _input('Dosen Pengampu', _dosen),
            FilledButton.icon(
              onPressed: _simpan,
              icon: const Icon(Icons.save),
              label: const Text('Simpan Mata Kuliah'),
            ),
          ],
        ),
      ),
    );
  }
}
