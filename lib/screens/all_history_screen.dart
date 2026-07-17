import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AllHistoryScreen extends StatelessWidget {
  const AllHistoryScreen({super.key});

  // Función para determinar el color de la tarjeta según la presión
  Color obtenerColorPresion(String sis, String dia) {
    int s = int.tryParse(sis) ?? 0;
    int d = int.tryParse(dia) ?? 0;
    if (s >= 140 || d >= 90) return Colors.red.shade200; // Peligro
    if (s >= 120 || d >= 80) return Colors.amber.shade200; // Atención
    return Colors.green.shade200; // Normal
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Historial General")),
      body: StreamBuilder<QuerySnapshot>(
        // USAMOS COLLECTION GROUP para buscar 'consultas' en todos los pacientes
        stream: FirebaseFirestore.instance
            .collectionGroup('consultas')
            .orderBy('fecha', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("No hay registros globales aún"));
          }

          return ListView.builder(
            itemCount: snapshot.data!.docs.length,
            itemBuilder: (context, index) {
              var data =
                  snapshot.data!.docs[index].data() as Map<String, dynamic>;

              // Extraemos valores con seguridad
              String sis = data['sistolica']?.toString() ?? '0';
              String dia = data['diastolica']?.toString() ?? '0';

              return Card(
                color: obtenerColorPresion(sis, dia),
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: ListTile(
                  title: Text(
                    "Paciente: ${data['nombrePaciente'] ?? 'Desconocido'}",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                      "Presión: $sis/$dia | FC: ${data['frecuenciaCardiaca'] ?? 'N/A'}\n"
                      "Fecha: ${data['fecha']?.toString().substring(0, 16) ?? 'Sin fecha'}"),
                  isThreeLine: true,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
