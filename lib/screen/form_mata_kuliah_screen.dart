import 'package:flutter/material.dart';
import '../models/mata_kuliah.dart';

class FormMataKuliahScreen extends StatefulWidget {
  final MataKuliah? mataKuliahEdit;

  const FormMataKuliahScreen({
    super.key,
    this.mataKuliahEdit,
  });

  @override
  State<FormMataKuliahScreen> createState() =>
      _FormMataKuliahScreenState();
}

class _FormMataKuliahScreenState
    extends State<FormMataKuliahScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _kodeController;
  late final TextEditingController _namaMkController;
  late final TextEditingController _sksController;
  late final TextEditingController _semesterController;
  late final TextEditingController _dosenController;

  @override
  void initState() {
    super.initState();

    final mk = widget.mataKuliahEdit;

    _kodeController = TextEditingController(text: mk?.kode ?? '');
    _namaMkController = TextEditingController(text: mk?.namaMk ?? '');
    _sksController = TextEditingController(
      text: mk?.sks.toString() ?? '',
    );
    _semesterController = TextEditingController(
      text: mk?.semester.toString() ?? '',
    );
    _dosenController = TextEditingController(
      text: mk?.dosenPengampu ?? '',
    );
  }

  @override
  void dispose() {
    _kodeController.dispose();
    _namaMkController.dispose();
    _sksController.dispose();
    _semesterController.dispose();
    _dosenController.dispose();
    super.dispose();
  }

  void _simpanData() {
    if (!_formKey.currentState!.validate()) return;

    final mataKuliah = MataKuliah(
      id: widget.mataKuliahEdit?.id ??
          DateTime.now().microsecondsSinceEpoch.toString(),
      kode: _kodeController.text.trim(),
      namaMk: _namaMkController.text.trim(),
      sks: int.parse(_sksController.text),
      semester: int.parse(_semesterController.text),
      dosenPengampu: _dosenController.text.trim(),
    );

    Navigator.pop(context, mataKuliah);
  }

  Widget _buatInput(
    String label,
    TextEditingController controller, {
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return '$label wajib diisi';
          }

          if (keyboardType == TextInputType.number &&
              int.tryParse(value.trim()) == null) {
            return '$label harus berupa angka';
          }

          return null;
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final sedangEdit = widget.mataKuliahEdit != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          sedangEdit ? 'Edit Mata Kuliah' : 'Tambah Mata Kuliah',
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buatInput('Kode Mata Kuliah', _kodeController),
              _buatInput('Nama Mata Kuliah', _namaMkController),
              _buatInput(
                'Jumlah SKS',
                _sksController,
                keyboardType: TextInputType.number,
              ),
              _buatInput(
                'Semester',
                _semesterController,
                keyboardType: TextInputType.number,
              ),
              _buatInput('Dosen Pengampu', _dosenController),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _simpanData,
                  icon: const Icon(Icons.save),
                  label: const Text('Simpan Data'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}