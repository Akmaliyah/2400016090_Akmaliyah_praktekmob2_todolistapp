import 'package:flutter/material.dart';

class ListTugas extends StatefulWidget {
  const ListTugas({super.key});

  @override
  State<ListTugas> createState() => _ListTugasState();
}

class _ListTugasState extends State<ListTugas> {
  // Daftar tugas
  List<Map<String, dynamic>> tasks = [
    {
      'title': 'Mengerjakan Laporan Praktikum Keamanan Informasi',
      'isDone': false,
    },
    {'title': 'Membuat Diagram BPMN AS-IS', 'isDone': false},
  ];

  final TextEditingController _taskController = TextEditingController();

  void _munculkanDialogTambah() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Tambah Tugas Baru'),
          content: TextField(
            controller: _taskController,
            decoration: const InputDecoration(
              hintText: 'Ketik nama tugas di sini',
            ),
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _taskController.clear();
              },
              child: const Text('Batal'),
            ),

            ElevatedButton(
              onPressed: () {
                if (_taskController.text.isNotEmpty) {
                  setState(() {
                    tasks.add({'title': _taskController.text, 'isDone': false});
                  });

                  Navigator.pop(context);
                  _taskController.clear();
                }
              },
              child: const Text('Tambah'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Daftar Tugas'),
        backgroundColor: const Color.fromARGB(255, 77, 124, 224),
        foregroundColor: Colors.white,
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 2,
            margin: const EdgeInsets.only(bottom: 10),

            child: ListTile(
              leading: Checkbox(
                activeColor: const Color.fromARGB(255, 77, 124, 224),
                value: tasks[index]['isDone'],
                onChanged: (bool? newValue) {
                  setState(() {
                    tasks[index]['isDone'] = newValue!;
                  });
                },
              ),

              title: Text(
                tasks[index]['title'],
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  decoration: tasks[index]['isDone']
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                  color: tasks[index]['isDone'] ? Colors.grey : Colors.black,
                ),
              ),
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: _munculkanDialogTambah,
        backgroundColor: const Color.fromARGB(255, 77, 124, 224),
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
    );
  }
}
