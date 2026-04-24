import 'package:flutter/material.dart';

void main() {
  runApp(const TaskPage());
}

class TaskPage extends StatefulWidget {
  const TaskPage({super.key});

  @override
  State<TaskPage> createState() => _TaskPageState();
}

class _TaskPageState extends State<TaskPage> {
  bool isBoardView = true;

  /// 🔹 TASK CARD
  Widget taskCard({
    required String title,
    required String project,
    required String team,
    required String priority,
    required String startDate,
    required String endDate,
    required String time,
    required String user,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Project + Priority
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(project,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, color: Colors.blue)),
              Text(priority,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, color: Colors.red)),
            ],
          ),

          const SizedBox(height: 8),

          Text(title,
              style:
              const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),

          Text(team, style: const TextStyle(color: Colors.grey)),

          const SizedBox(height: 8),

          Row(
            children: [
              const Icon(Icons.calendar_today, size: 12),
              const SizedBox(width: 4),
              Text(startDate, style: const TextStyle(fontSize: 10)),
              const SizedBox(width: 10),
              Text(endDate, style: const TextStyle(fontSize: 10)),
            ],
          ),

          const SizedBox(height: 8),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(time),
              CircleAvatar(
                radius: 10,
                child: Text(user, style: const TextStyle(fontSize: 10)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// 🔹 STATUS COLUMN (FIXED SCROLL)
  Widget statusColumn({
    required String title,
    required int count,
    required List<Widget> tasks,
  }) {
    return Container(
      width: 260,
      margin: const EdgeInsets.all(10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              CircleAvatar(
                radius: 10,
                child: Text('$count',
                    style: const TextStyle(fontSize: 10)),
              ),
            ],
          ),

          const SizedBox(height: 10),

          /// ✅ FIX: scroll inside column
          Expanded(
            child: ListView(
              children: tasks,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.white,

        /// 🔹 APP BAR
        appBar: AppBar(
          title: const Text("Proschool"),
          centerTitle: true,
        ),

        /// 🔥 BODY
        body: Column(
          children: [

            /// Title
            const ListTile(
              title: Text(
                'Task',
                style:
                TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
              subtitle: Text('Manage and track all your tasks'),
            ),

            /// Add Button
            Padding(
              padding: const EdgeInsets.all(10),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: const Color.fromRGBO(79, 57, 246, 1),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add, color: Colors.white),
                    SizedBox(width: 5),
                    Text('Add Task',
                        style: TextStyle(color: Colors.white)),
                  ],
                ),
              ),
            ),

            /// Search
            Padding(
              padding: const EdgeInsets.all(10),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search Tasks...',
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),

            /// 🔥 YOUR BUTTON ROW (WORKING)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  isBoardView = true;
                                });
                              },
                              child: Container(
                                padding:
                                const EdgeInsets.symmetric(vertical: 10),
                                decoration: BoxDecoration(
                                  color: isBoardView
                                      ? Colors.white
                                      : Colors.transparent,
                                  borderRadius:
                                  BorderRadius.circular(12),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.grid_view,
                                        color: isBoardView
                                            ? Colors.blue
                                            : Colors.black54),
                                    const SizedBox(width: 5),
                                    Text("Board",
                                        style: TextStyle(
                                            color: isBoardView
                                                ? Colors.blue
                                                : Colors.black54)),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  isBoardView = false;
                                });
                              },
                              child: Container(
                                padding:
                                const EdgeInsets.symmetric(vertical: 10),
                                decoration: BoxDecoration(
                                  color: !isBoardView
                                      ? Colors.white
                                      : Colors.transparent,
                                  borderRadius:
                                  BorderRadius.circular(12),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.list,
                                        color: !isBoardView
                                            ? Colors.blue
                                            : Colors.black54),
                                    const SizedBox(width: 5),
                                    Text("List",
                                        style: TextStyle(
                                            color: !isBoardView
                                                ? Colors.blue
                                                : Colors.black54)),
                                  ],
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(width: 10),

                          /// Filter Button
                          Stack(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  border:
                                  Border.all(color: Colors.grey),
                                  borderRadius:
                                  BorderRadius.circular(15),
                                ),
                                child: const Icon(Icons.tune),
                              ),
                              Positioned(
                                right: 0,
                                top: 0,
                                child: Container(
                                  padding: const EdgeInsets.all(5),
                                  decoration: const BoxDecoration(
                                    color: Colors.blue,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Text("1",
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 10)),
                                ),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            /// 🔥 MAIN CONTENT
            Expanded(
              child: isBoardView
                  ? SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    statusColumn(
                      title: "PENDING",
                      count: 3,
                      tasks: [
                        taskCard(
                          title: "Task 1",
                          project: "ProSchool",
                          team: "Team A",
                          priority: "HIGH",
                          time: "1:00",
                          user: "A",
                          startDate: "1/1/2026",
                          endDate: "2/1/2026",
                        ),
                        taskCard(
                          title: "Task 2",
                          project: "ProSchool",
                          team: "Team A",
                          priority: "HIGH",
                          time: "1:00",
                          user: "B",
                          startDate: "1/1/2026",
                          endDate: "2/1/2026",
                        ),
                        taskCard(
                          title: "Task 3",
                          project: "ProSchool",
                          team: "Team A",
                          priority: "HIGH",
                          time: "1:00",
                          user: "C",
                          startDate: "1/1/2026",
                          endDate: "2/1/2026",
                        ),
                      ],
                    ),
                  ],
                ),
              )
                  : ListView(
                padding: const EdgeInsets.all(10),
                children: [
                  taskCard(
                    title: "List Task",
                    project: "Marketing",
                    team: "Team B",
                    priority: "MEDIUM",
                    startDate: "1/1/2026",
                    endDate: "2/1/2026",
                    time: "2:00",
                    user: "D",
                  ),
                ],
              ),
            ),

            /// Bottom Nav
            Container(
              padding: const EdgeInsets.all(15),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(children: [Icon(Icons.grid_view), Text('Tasks')]),
                  Column(children: [Icon(Icons.person), Text('My Tasks')]),
                  Column(children: [Icon(Icons.folder), Text('Projects')]),
                  Column(children: [Icon(Icons.menu), Text('Menu')]),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}