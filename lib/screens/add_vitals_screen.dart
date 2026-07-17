import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AddVitalsScreen extends StatefulWidget {
  final String patientId;
  final String patientName;

  const AddVitalsScreen(
      {super.key, required this.patientId, required this.patientName});

  @override
  State<AddVitalsScreen> createState() => _AddVitalsScreenState();
}

class _AddVitalsScreenState extends State<AddVitalsScreen> {
  // Definición de todos los controladores
  final _sistolica = TextEditingController();
  final _diastolica = TextEditingController();
  final _frecuencia = TextEditingController();
  final _obs = TextEditingController();
  final _diag = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Consulta: ${widget.patientName}")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
                controller: _sistolica,
                decoration:
                    const InputDecoration(labelText: "Presión Sistólica")),
            TextField(
                controller: _diastolica,
                decoration:
                    const InputDecoration(labelText: "Presión Diastólica")),
            TextField(
                controller: _frecuencia,
                decoration:
                    const InputDecoration(labelText: "Frecuencia Cardíaca")),
            TextField(
                controller: _obs,
                decoration: const InputDecoration(labelText: "Observaciones")),
            TextField(
                controller: _diag,
                decoration: const InputDecoration(labelText: "Diagnóstico")),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                // Guardado en la subcolección del paciente específico
                await FirebaseFirestore.instance
                    .collection('pacientes')
                    .doc(widget.patientId)
                    .collection('consultas')
                    .add({
                  'idPaciente': widget.patientId,
                  'nombrePaciente': widget.patientName,
                  'fecha': DateTime.now().toString(),
                  'sistolica': _sistolica.text,
                  'diastolica': _diastolica.text,
                  'frecuenciaCardiaca': _frecuencia.text,
                  'observaciones': _obs.text,
                  'diagnostico': _diag.text,
                });

                if (mounted) Navigator.pop(context);
              },
              child: const Text("Guardar Registro"),
            )
          ],
        ),
      ),
    );
  }

  // Importante: liberar memoria de los controladores
  @override
  void dispose() {
    _sistolica.dispose();
    _diastolica.dispose();
    _frecuencia.dispose();
    _obs.dispose();
    _diag.dispose();
    super.dispose();
  }
}
