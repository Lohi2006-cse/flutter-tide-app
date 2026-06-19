import 'package:flutter/material.dart';

void main() {
  runApp(const TideApp());
}

class TideApp extends StatefulWidget {
  const TideApp({super.key});

  @override
  State<TideApp> createState() => _TideAppState();
}

class _TideAppState extends State<TideApp> {
  bool darkMode = false;

  String selectedCategory = "All";

  List<Map<String, dynamic>> tasks = [
    {
      "title": "Submit DBMS Assignment",
      "category": "Study",
      "priority": "HIGH",
      "done": false,
    },
    {
      "title": "Call Amma 6 PM",
      "category": "Personal",
      "priority": "MED",
      "done": false,
    },
    {
      "title": "Gym - Leg Day",
      "category": "Personal",
      "priority": "LOW",
      "done": false,
    },
    {
      "title": "Review Figma Prototype",
      "category": "Work",
      "priority": "MED",
      "done": false,
    },
  ];

  void addTask() {
    TextEditingController controller = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Add Task"),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(hintText: "Enter task name"),
          ),
          actions: [
            TextButton(
              onPressed: () {
                if (controller.text.isNotEmpty) {
                  setState(() {
                    tasks.add({
                      "title": controller.text,
                      "category": "Personal",
                      "priority": "LOW",
                      "done": false,
                    });
                  });
                }
                Navigator.pop(context);
              },
              child: const Text("Add"),
            ),
          ],
        );
      },
    );
  }

  List<Map<String, dynamic>> get filteredTasks {
    if (selectedCategory == "All") {
      return tasks;
    }

    return tasks.where((task) => task["category"] == selectedCategory).toList();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: darkMode ? ThemeData.dark() : ThemeData.light(),

      home: Scaffold(
        backgroundColor: darkMode ? Colors.black : const Color(0xFFF5F1EB),

        floatingActionButton: FloatingActionButton(
          onPressed: addTask,
          child: Text(filteredTasks.length.toString()),
        ),

        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "Good evening 👋",
                          style: TextStyle(color: Colors.grey),
                        ),
                        SizedBox(height: 5),
                        Text(
                          "Today",
                          style: TextStyle(
                            fontSize: 42,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    IconButton(
                      icon: Icon(darkMode ? Icons.light_mode : Icons.dark_mode),
                      onPressed: () {
                        setState(() {
                          darkMode = !darkMode;
                        });
                      },
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      categoryChip("All"),
                      categoryChip("Personal"),
                      categoryChip("Study"),
                      categoryChip("Work"),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                Expanded(
                  child: ListView.builder(
                    itemCount: filteredTasks.length,
                    itemBuilder: (context, index) {
                      final task = filteredTasks[index];

                      return taskCard(task);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget categoryChip(String name) {
    bool active = selectedCategory == name;

    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedCategory = name;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: active ? Colors.black : Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            name,
            style: TextStyle(color: active ? Colors.white : Colors.black),
          ),
        ),
      ),
    );
  }

  Widget taskCard(Map<String, dynamic> task) {
    Color priorityColor;

    switch (task["priority"]) {
      case "HIGH":
        priorityColor = Colors.red.shade100;
        break;
      case "MED":
        priorityColor = Colors.orange.shade100;
        break;
      default:
        priorityColor = Colors.green.shade100;
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: ListTile(
        leading: GestureDetector(
          onTap: () {
            setState(() {
              task["done"] = !task["done"];
            });
          },
          child: CircleAvatar(
            backgroundColor: task["done"] ? Colors.green : Colors.white,
            child: task["done"]
                ? const Icon(Icons.check, color: Colors.white)
                : null,
          ),
        ),

        title: Text(
          task["title"],
          style: TextStyle(
            decoration: task["done"]
                ? TextDecoration.lineThrough
                : TextDecoration.none,
          ),
        ),

        subtitle: Text(task["category"]),

        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: priorityColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(task["priority"]),
        ),
      ),
    );
  }
}
