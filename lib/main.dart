import 'package:flutter/material.dart';

// الدالة الرئيسية التي تشغل التطبيق
void main() => runApp(const TaskApp());

class TaskApp extends StatelessWidget {
  const TaskApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task Manager',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        // استخدم Light theme لألوان العناصر
        brightness: Brightness.light,
      ),
      // تبدأ هنا صفحة عرض المهام
      home: const SecondPage(),
      // تحديد المسارات (Routes) للتنقل بين الصفحات
      routes: {
        '/addTask': (context) => const AddTaskPage(),
      },
    );
  }
}

// =========================================================================
// ************************** SecondPage (عرض المهام) ***********************
// =========================================================================

class SecondPage extends StatefulWidget {
  const SecondPage({super.key});

  @override
  State<SecondPage> createState() => _SecondPageState();
}

class _SecondPageState extends State<SecondPage> {
  // قائمة المهام الأولية (يمكنك نقلها لاحقاً إلى مكان لإدارة الحالة)
  List<Map<String, dynamic>> tasks = [
    {"title": "Design New UI For Dashboard", "done": false},
    {"title": "Design New UI For Dashboard", "done": false},
    {"title": "Design New UI For Dashboard", "done": true},
    {"title": "Design New UI For Dashboard", "done": false},
    {"title": "Design New UI For Dashboard", "done": true},
    {"title": "Design New UI For Dashboard", "done": false},
    {"title": "Design New UI For Dashboard", "done": true},
    {"title": "Design New UI For Dashboard", "done": true},
    {"title": "Design New UI For Dashboard", "done": true},
    {"title": "Design New UI For Dashboard", "done": true},
  ];

  @override
  Widget build(BuildContext context) {
    int completedTasks = tasks.where((t) => t['done'] as bool).length;
    double progressValue =
        tasks.isNotEmpty ? completedTasks / tasks.length : 0.0;

    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xff007AFF),
        unselectedItemColor: const Color(0xff49454F),
        // يمكنك إضافة منطق التنقل هنا عند الضغط على الأزرار
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.check_circle_outline),
            label: 'Completed',
          ),
        ],
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 25),
                const Text(
                  'Good Morning, Ali',
                  style: TextStyle(
                    fontSize: 32,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  "Monday, July 14",
                  style: TextStyle(
                    color: Color(0xff999999),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 16.0),
                // قسم التقدم
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'My Day Progress',
                      style:
                          TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      borderRadius: BorderRadius.circular(10),
                      minHeight: 8,
                      value: progressValue,
                      color: const Color(0xff2B7FFF),
                      backgroundColor: Colors.grey[300],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '$completedTasks/${tasks.length} Tasks Completed',
                      style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color(0xff90A1B9)),
                    ),
                    const SizedBox(height: 30),

                    // قائمة المهام
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.only(
                          top: 10, left: 15, right: 15, bottom: 15),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 50,
                            offset: Offset(0, 5),
                          )
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Tasks',
                            style: TextStyle(
                                fontSize: 20,
                                color: Colors.black,
                                fontWeight: FontWeight.bold),
                          ),
                          ListView.builder(
                            shrinkWrap: true,
                            padding: const EdgeInsets.only(top: 10),
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: tasks.length,
                            itemBuilder: (context, index) {
                              return CheckboxListTile(
                                activeColor: const Color(0xff2B7FFF),
                                checkColor: Colors.white,
                                controlAffinity:
                                    ListTileControlAffinity.leading,
                                title: Text(
                                  tasks[index]["title"],
                                  style: TextStyle(
                                    decoration: tasks[index]["done"] as bool
                                        ? TextDecoration.lineThrough
                                        : null,
                                    color: tasks[index]['done'] as bool
                                        ? const Color(0xff646262)
                                        : const Color(0xdd232323),
                                  ),
                                ),
                                value: tasks[index]["done"] as bool,
                                onChanged: (val) {
                                  setState(() {
                                    tasks[index]["done"] = val!;
                                  });
                                },
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xff2B7FFF),
        onPressed: () {
          // التنقل إلى صفحة AddTaskPage باستخدام Navigator
          Navigator.pushNamed(context, '/addTask');
        },
        child: const Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),
    );
  }
}

// =========================================================================
// ************************* AddTaskPage (إضافة مهمة) ***********************
// =========================================================================

class AddTaskPage extends StatefulWidget {
  const AddTaskPage({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _AddTaskPageState createState() => _AddTaskPageState();
}

class _AddTaskPageState extends State<AddTaskPage> {
  DateTime? selectedDate;
  List<bool> selectedPriority = [true, false, false];
  final List<String> priorities = ['Low', 'Medium', 'High'];
  final List<String> tags = [
    'Work',
    'Personal',
    'Flutter',
    'DS',
    'Math',
    'Dart'
  ];

  Future<void> _pickDate() async {
    DateTime? date = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (date != null) {
      setState(() => selectedDate = date);
    }
  }

  void _removeTag(String tag) {
    setState(() => tags.remove(tag));
  }

  String _formatDate(DateTime date) {
    // تنسيق التاريخ ليكون MM/DD/YYYY
    return '${date.month.toString().padLeft(2, '0')}/${date.day.toString().padLeft(2, '0')}/${date.year}';
  }

  Future<void> _showAddTagDialog() async {
    String? newTag = await showDialog<String>(
      context: context,
      builder: (context) {
        TextEditingController controller = TextEditingController();
        return AlertDialog(
          title: const Text("Add New Tag"),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(hintText: "Enter tag"),
            autofocus: true,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                final tag = controller.text.trim();
                if (tag.isNotEmpty) {
                  Navigator.pop(context, tag);
                }
              },
              child: const Text("Add"),
            ),
          ],
        );
      },
    );

    if (newTag != null && !tags.contains(newTag)) {
      setState(() {
        tags.add(newTag);
      });
    }
  }

  void _submitTask() {
    // منطق حفظ المهمة هنا
    final selectedPriorityIndex = selectedPriority.indexOf(true);
    final priority =
        selectedPriorityIndex != -1 ? priorities[selectedPriorityIndex] : 'Low';

    print('Task Date: $selectedDate');
    print('Task Priority: $priority');
    print('Task Tags: $tags');

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Task Added! Priority: $priority')),
    );
    // العودة إلى الصفحة السابقة (صفحة المهام الرئيسية) بعد الإضافة
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Task")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- قسم اختيار التاريخ ---
              const Text("Date",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              TextFormField(
                readOnly: true,
                onTap: _pickDate,
                decoration: const InputDecoration(
                  hintText: 'mm/dd/yyyy',
                  suffixIcon: Icon(Icons.calendar_today),
                ),
                controller: TextEditingController(
                  text: selectedDate == null ? '' : _formatDate(selectedDate!),
                ),
              ),
              const SizedBox(height: 20),

              // --- قسم تحديد الأولوية ---
              const Text("Priority",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ToggleButtons(
                isSelected: selectedPriority,
                onPressed: (index) {
                  setState(() {
                    for (int i = 0; i < selectedPriority.length; i++) {
                      selectedPriority[i] = i == index;
                    }
                  });
                },
                children: priorities
                    .map((e) => Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Text(e),
                        ))
                    .toList(),
              ),
              const SizedBox(height: 20),

              // --- قسم العلامات (Tags) ---
              const Text("Tags",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              Wrap(
                spacing: 8.0,
                children: tags
                    .map((tag) => Chip(
                          label: Text(tag),
                          backgroundColor: Colors.green[100],
                          deleteIcon: const Icon(Icons.close),
                          onDeleted: () => _removeTag(tag),
                        ))
                    .toList(),
              ),
              TextButton.icon(
                onPressed: _showAddTagDialog,
                icon: const Icon(Icons.add),
                label: const Text("Add Tags"),
              ),
              const SizedBox(height: 30),

              // --- زر الإضافة الرئيسي ---
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submitTask, // تنفيذ الإضافة
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    "Add Task",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
