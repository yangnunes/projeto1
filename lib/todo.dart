import 'package:flutter/material.dart';

// Minha classe para salvar os dados de cada tarefa
class Task {
  String name;
  bool isCompleted;
  DateTime date; // Guarda a data que veio do calendario

  Task({required this.name, this.isCompleted = false, required this.date});
}

class TodoPage extends StatefulWidget {
  final DateTime dataSelecionada;

  const TodoPage({Key? key, required this.dataSelecionada}) : super(key: key);

  @override
  _TodoPageState createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  // Minha lista que vai guardar todas as tarefas na memoria
  static final List<Task> _allTasks = [];

  // Variavel simples para pegar o texto que eu digitar
  String _newTaskName = '';

  // Janelinha que abre para digitar a nova tarefa
  void _showAddTaskDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Adicionar Tarefa'),
          content: TextField(
            onChanged: (value) {
              _newTaskName = value; // Salva o texto digitado aqui
            },
            decoration: const InputDecoration(hintText: 'Nome da tarefa'),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Fecha sem salvar
              },
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () {
                if (_newTaskName != "") {
                  setState(() {
                    _allTasks.add(
                      Task(
                        name: _newTaskName,
                        isCompleted: false,
                        date: widget
                            .dataSelecionada, // Coloca a tarefa no dia certo
                      ),
                    );
                  });
                }
                Navigator.pop(context); // Fecha a janelinha
              },
              child: const Text('Adicionar'),
            ),
          ],
        );
      },
    );
  }

  // Janelinha para confirmar a exclusao de tudo
  void _showClearAllDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Apagar todas as tarefas?'),
          content: const Text(
            'Isso vai excluir permanentemente todas as tarefas salvas.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Fecha sem apagar
              },
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  _allTasks.clear(); // Limpa a lista inteira da memória
                });
                Navigator.pop(context); // Fecha o aviso
              },
              child: const Text(
                'Apagar Tudo',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // Pegando apenas as tarefas do dia clicado
    List<Task> tasksDoDia = [];
    for (var task in _allTasks) {
      if (task.date.year == widget.dataSelecionada.year &&
          task.date.month == widget.dataSelecionada.month &&
          task.date.day == widget.dataSelecionada.day) {
        tasksDoDia.add(task);
      }
    }

    // Listas separadas para organizar depois
    List<Task> pendentes = [];
    List<Task> concluidas = [];

    // Separando o que esta pronto do que nao esta
    for (var task in tasksDoDia) {
      if (task.isCompleted == false) {
        pendentes.add(task);
      } else {
        concluidas.add(task);
      }
    }

    // Colocando as duas listas em ordem alfabetica
    pendentes.sort(
      (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
    );
    concluidas.sort(
      (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
    );

    // Juntando tudo para mostrar na tela (as nao concluidas ficam em cima)
    List<Task> listaFinal = [];
    listaFinal.addAll(pendentes);
    listaFinal.addAll(concluidas);

    String dataFormatada =
        "${widget.dataSelecionada.day}/${widget.dataSelecionada.month}/${widget.dataSelecionada.year}";

    return Scaffold(
      appBar: AppBar(
        title: Text('To-Do List - $dataFormatada'),
        backgroundColor: const Color.fromARGB(255, 84, 2, 95), // Roxo escuro
      ),
      body: Column(
        children: [
          // Banner preto com o meu Nome e RA
          Container(
            color: Colors.black,
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 12.0,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  'Bem-vindo, Yang Nunes!',
                  style: TextStyle(
                    color: Color.fromARGB(255, 146, 1, 190),
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'RA: 1190396-1',
                  style: TextStyle(
                    color: Color.fromARGB(255, 146, 1, 190),
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          // Corpo principal roxo com a listagem das tarefas
          Expanded(
            child: Container(
              color: const Color.fromARGB(255, 172, 29, 254), // Roxo de fundo
              padding: const EdgeInsets.all(16.0),
              child: listaFinal.isEmpty
                  ? const Center(
                      child: Text(
                        'Nenhuma tarefa para este dia.',
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                    )
                  : ListView.builder(
                      itemCount: listaFinal.length,
                      itemBuilder: (context, index) {
                        final item = listaFinal[index];

                        // Desenho de cada linha da minha lista
                        return Container(
                          margin: const EdgeInsets.symmetric(vertical: 5.0),
                          padding: const EdgeInsets.all(10.0),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Checkbox(
                                    value: item.isCompleted,
                                    onChanged: (bool? value) {
                                      setState(() {
                                        item.isCompleted =
                                            value ?? false; // Muda o status
                                      });
                                    },
                                  ),
                                  Text(
                                    item.name,
                                    style: TextStyle(
                                      fontSize: 16,
                                      decoration: item.isCompleted
                                          ? TextDecoration
                                                .lineThrough // Risca o texto se tiver pronto
                                          : TextDecoration.none,
                                      color: item.isCompleted
                                          ? Colors.grey
                                          : Colors.black,
                                    ),
                                  ),
                                ],
                              ),
                              // Botao vermelho para apagar a tarefa
                              IconButton(
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),
                                onPressed: () {
                                  setState(() {
                                    _allTasks.remove(
                                      item,
                                    ); // Deleta da lista principal
                                  });
                                },
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),
          ),
        ],
      ),

      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // Botão oval de "Limpar Tudo"
          FloatingActionButton.extended(
            onPressed: () {
              _showClearAllDialog(context);
            },
            backgroundColor: const Color.fromARGB(
              255,
              84,
              2,
              95,
            ), // Roxo escuro para destacar
            label: const Text(
              'Limpar Tudo',
              style: TextStyle(
                color: Color.fromARGB(255, 98, 255, 106), // Letra verde do tema
                fontWeight: FontWeight.bold,
              ),
            ),
            icon: const Icon(
              Icons.delete_sweep,
              color: Color.fromARGB(255, 98, 255, 106),
            ),
          ),
          const SizedBox(width: 12), // Espaço entre os botões
          // Botão redondo tradicional de adicionar (+)
          FloatingActionButton(
            onPressed: () {
              _showAddTaskDialog(context);
            },
            backgroundColor: const Color.fromARGB(
              255,
              98,
              255,
              106,
            ), // Verde do tema
            child: const Icon(Icons.add, color: Color.fromARGB(255, 84, 2, 95)),
          ),
        ],
      ),
    );
  }
}
