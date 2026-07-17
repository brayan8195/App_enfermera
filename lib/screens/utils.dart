import 'package:flutter/material.dart'; // <--- ESTO ES LO QUE FALTA

Color obtenerColorPresion(String sis, String dia) {
  int s = int.tryParse(sis) ?? 0;
  int d = int.tryParse(dia) ?? 0;
  if (s >= 140 || d >= 90) return Colors.red.shade200;
  if (s >= 120 || d >= 80) return Colors.amber.shade200;
  return Colors.green.shade200;
}
