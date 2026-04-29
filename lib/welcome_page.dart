import 'package:flutter/material.dart';
import 'listtugas.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 77, 124, 224),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 150, 198, 237),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.assignment,
                  size: 80,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment
                    .center, // Memastikan isinya ada di tengah layar
                children: [
                  const Text(
                    'Hallo, List Tugas-Tugas Kamu Di sini',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(width: 5),

                  const Icon(Icons.star, size: 28, color: Colors.orange),
                ],
              ),

              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ListTugas()),
                  );
                },
                child: const Text('Lihat Daftar Tugas'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
