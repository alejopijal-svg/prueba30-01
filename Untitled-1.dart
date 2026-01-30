import 'package:flutter/material.dart';

void main() {
  runApp(const TaskApp());
}

class TaskApp extends StatelessWidget {
  const TaskApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const TaskHome(),
    );
  }
}

class TaskHome extends StatefulWidget {
  const TaskHome({super.key});

  @override
  State<TaskHome> createState() => _TaskHomeState();
}

class _TaskHomeState extends State<TaskHome> {
  final TextEditingController _controller = TextEditingController();

  List<Map<String, dynamic>> tareas = [];

  void agregarTarea() {
    if (_controller.text.trim().isNotEmpty) {
      setState(() {
        tareas.add({'texto': _controller.text.trim(), 'completada': false});
        _controller.clear();
      });
    }
  }

  void cambiarEstado(int index) {
    setState(() {
      tareas[index]['completada'] = !tareas[index]['completada'];
    });
  }

  void eliminarTarea(int index) {
    setState(() {
      tareas.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TaskFlow - DartPad'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Ingrese una tarea',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: agregarTarea,
              child: const Text('Agregar tarea'),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: tareas.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: Checkbox(
                      value: tareas[index]['completada'],
                      onChanged: (_) => cambiarEstado(index),
                    ),
                    title: Text(
                      tareas[index]['texto'],
                      style: TextStyle(
                        decoration: tareas[index]['completada']
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => eliminarTarea(index),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
