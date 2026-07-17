import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'add_vitals_screen.dart'; // Importamos la nueva pantalla

class PatientListScreen extends StatelessWidget {
  const PatientListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Lista de Pacientes")),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('pacientes').snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError)
            return Center(child: Text("Error: ${snapshot.error}"));
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("No hay pacientes registrados"));
          }

          return ListView.builder(
            itemCount: snapshot.data!.docs.length,
            itemBuilder: (context, index) {
              var p = snapshot.data!.docs[index];
              var data = p.data() as Map<String, dynamic>;

              String nombre = data['nombre'] ?? 'Sin nombre';

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: ListTile(
                  leading: const Icon(Icons.person, color: Colors.blue),
                  title: Text(nombre),
                  trailing: const Icon(Icons.add_circle_outline),
                  onTap: () {
                    // Navegamos pasando el ID y el nombre
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AddVitalsScreen(
                            patientId: p.id, patientName: nombre),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
