import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AddPatientScreen extends StatelessWidget {
  const AddPatientScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController nameCtrl = TextEditingController();
    final TextEditingController ageCtrl = TextEditingController();
    final TextEditingController sexCtrl = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text("Agregar Paciente")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(labelText: "Nombre")),
            TextField(
                controller: ageCtrl,
                decoration: const InputDecoration(labelText: "Edad"),
                keyboardType: TextInputType.number),
            TextField(
                controller: sexCtrl,
                decoration: const InputDecoration(labelText: "Sexo")),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green, foregroundColor: Colors.white),
              onPressed: () {
                FirebaseFirestore.instance.collection('pacientes').add({
                  'nombre': nameCtrl.text,
                  'edad': ageCtrl.text,
                  'sexo': sexCtrl.text,
                });
                Navigator.pop(context);
              },
              child: const Text("Guardar"),
            )
          ],
        ),
      ),
    );
  }
}
