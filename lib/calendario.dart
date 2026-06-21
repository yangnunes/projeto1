import 'package:flutter/material.dart';
import 'todo.dart'; // Importa o nome exato do teu ficheiro na pasta lib

class CalendarPage extends StatefulWidget {
  @override
  _CalendarPageState createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  DateTime dataSelecionada = DateTime.now();

  void _abrirCalendario() async {
    DateTime? dataEscolhida = await showDatePicker(
      context: context,
      initialDate: dataSelecionada,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );

    if (dataEscolhida != null) {
      setState(() {
        dataSelecionada = dataEscolhida;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    String dataFormatada =
        "${dataSelecionada.day}/${dataSelecionada.month}/${dataSelecionada.year}";

    return Scaffold(
      appBar: AppBar(
        title: const Text('Calendário de Tarefas'),
        backgroundColor: const Color.fromARGB(255, 84, 2, 95),
      ),
      body: Container(
        color: const Color.fromARGB(255, 172, 29, 254),
        width: double.infinity,
        padding: const EdgeInsets.all(30.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Bem Vindo!',
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Escolha uma data para gerenciar suas tarefas:',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),
            const SizedBox(height: 50),
            Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: const Color.fromARGB(255, 98, 255, 106),
                  width: 2,
                ),
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.calendar_today_rounded,
                    size: 70,
                    color: Color.fromARGB(255, 84, 2, 95),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    dataFormatada,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: _abrirCalendario,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 84, 2, 95),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text('Mudar de Dia', style: TextStyle(fontSize: 18)),
            ),
            const SizedBox(height: 60),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        TodoPage(dataSelecionada: dataSelecionada),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 98, 255, 106),
                foregroundColor: const Color.fromARGB(255, 84, 2, 95),
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Acessar Lista de Tarefas',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
