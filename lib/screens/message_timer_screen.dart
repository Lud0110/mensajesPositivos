import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class MessageTimerScreen extends StatefulWidget {
  @override
  _MessageTimerScreenState createState() => _MessageTimerScreenState();
}

class _MessageTimerScreenState extends State<MessageTimerScreen> {
  String? uid;
  int segundos = 0;
  int minutos = 0;
  int horas = 0;

  @override
  void initState() {
    super.initState();
    uid = FirebaseAuth.instance.currentUser?.uid;
  }

  Future<void> _toggleSeleccion(String mensajeId, bool seleccionado) async {
    await FirebaseFirestore.instance
        .collection('usuarios')
        .doc(uid)
        .collection('mensajes')
        .doc(mensajeId)
        .update({'seleccionado': seleccionado});
  }

  Future<void> _aplicarTiempo() async {
    int totalSegundos = (horas * 3600) + (minutos * 60) + segundos;

    final mensajesSeleccionados = await FirebaseFirestore.instance
        .collection('usuarios')
        .doc(uid)
        .collection('mensajes')
        .where('seleccionado', isEqualTo: true)
        .get();

    for (var doc in mensajesSeleccionados.docs) {
      await doc.reference.update({'tiempo': totalSegundos});
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Tiempo actualizado para mensajes seleccionados")),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (uid == null) {
      return Scaffold(
        appBar: AppBar(title: Text("Configurar Tiempo de Mensajes")),
        body: Center(child: Text("No hay usuario autenticado.")),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text("Configurar Tiempo de Mensajes")),
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('usuarios')
                  .doc(uid)
                  .collection('mensajes')
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(child: Text("Error: ${snapshot.error}"));
                }
                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return Center(child: Text("No hay mensajes disponibles."));
                }

                final mensajes = snapshot.data!.docs;

                return ListView.builder(
                  itemCount: mensajes.length,
                  itemBuilder: (context, index) {
                    final data = mensajes[index].data() as Map<String, dynamic>;
                    final contenido = data['contenido'] ?? 'Sin contenido';
                    final tiempo = data['tiempo'] ?? 0;
                    final seleccionado = data['seleccionado'] ?? false;
                    final mensajeId = mensajes[index].id;

                    return SwitchListTile(
                      title: Text(contenido),
                      subtitle: Text("Tiempo: $tiempo segundos"),
                      value: seleccionado,
                      onChanged: (value) {
                        _toggleSeleccion(mensajeId, value);
                      },
                    );
                  },
                );
              },
            ),
          ),
          Divider(),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Text("Configurar tiempo para mensajes seleccionados"),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildNumberPicker("Horas", horas, (v) => setState(() => horas = v)),
                    SizedBox(width: 10),
                    _buildNumberPicker("Min", minutos, (v) => setState(() => minutos = v)),
                    SizedBox(width: 10),
                    _buildNumberPicker("Seg", segundos, (v) => setState(() => segundos = v)),
                  ],
                ),
                SizedBox(height: 10),
                ElevatedButton(
                  onPressed: _aplicarTiempo,
                  child: Text("Aplicar tiempo"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNumberPicker(String label, int value, ValueChanged<int> onChanged) {
    return Column(
      children: [
        Text(label),
        Row(
          children: [
            IconButton(
              icon: Icon(Icons.remove),
              onPressed: () => onChanged(value > 0 ? value - 1 : 0),
            ),
            Text(value.toString(), style: TextStyle(fontSize: 18)),
            IconButton(
              icon: Icon(Icons.add),
              onPressed: () => onChanged(value + 1),
            ),
          ],
        ),
      ],
    );
  }
}
