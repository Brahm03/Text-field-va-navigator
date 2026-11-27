import 'package:google_fonts/google_fonts.dart';
import 'package:kun_uz/colors/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Map> tasklar = [
    {
      "id": 1,
      "name": "Project qilish",
      "note": "Mobile dasturni tzsini yozib chiqish",
      "isDone": false,
    },
    {
      'id': 2,
      "name": "Dasturni bug fix qilish",
      "note": "bug fix",
      "isDone": false,
    },
    {
      "id": 3,
      "name": "Dasturni app store ga joylash",
      "note": "relase chiqarish",
      "isDone": true,
    },
    {"id": 4, "name": "Dam olish", "note": "hafta oxirida", "isDone": false},
  ];

  TextEditingController vazifaNomiController = TextEditingController();
  TextEditingController qoshimchaMalumotController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (context) => Container(
              height: 500,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.grey,
                borderRadius: BorderRadius.circular(40),
              ),
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Column(
                children: [
                  Text(
                    'Yangi vazifa yaratish',
                    style: GoogleFonts.gabarito(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextField(
                    controller: vazifaNomiController,
                    decoration: InputDecoration(
                      hintText: 'Vazifa nomini kiriting',
                    ),
                  ),
                  TextField(
                    controller: qoshimchaMalumotController,
                    decoration: InputDecoration(
                      hintText: 'qoșimça malumotlar uçun',
                    ),
                  ),
                  SizedBox(height: 50),
                  FilledButton(
                    onPressed: () {
                      tasklar.add({
                        "id": tasklar.length + 1,
                        "name": vazifaNomiController.text,
                        "note": qoshimchaMalumotController.text,
                        "isDone": false,
                      });
                      vazifaNomiController.clear();
                      qoshimchaMalumotController.clear();
                      setState(() {});
                      Navigator.pop(context);
                    },
                    child: Text('Saqlaş'),
                  ),
                ],
              ),
            ),
          );
        },
        child: Icon(Icons.add),
      ),
      appBar: AppBar(
        actions: [
          IconButton.filled(
            onPressed: () {
              showModalBottomSheet(
                context: context,
                builder: (context) => Container(
                  height: 500,
                  width: double.infinity,
                  color: Colors.red,
                  child: Center(
                    child: IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: Icon(Icons.remove),
                    ),
                  ),
                ),
              );
            },
            icon: Icon(Icons.notifications),
          ),
        ],
        title: Text(
          'Task',
          style: GoogleFonts.gabarito(
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Vazifalar',
              style: GoogleFonts.gabarito(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            ListView(
              shrinkWrap: true, // * joyini ozi aniqlaydi
              scrollDirection: Axis.vertical,
              children: List.generate(
                tasklar.length,
                (index) => InkWell(
                  onTap: () {
                    print('bosildi ${tasklar[index]}');
                    if (tasklar[index]['isDone'] == true) {
                      tasklar[index]['isDone'] = false;
                    } else {
                      tasklar[index]['isDone'] = true;
                    }
                    setState(() {});
                  },
                  child: Card(
                    child: ListTile(
                      leading: CircleAvatar(
                        child: Text(tasklar[index]['id'].toString()),
                      ),
                      title: Text(tasklar[index]['name']),
                      subtitle: Text(tasklar[index]['note']),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton.outlined(
                            onPressed: () {
                              tasklar.removeAt(index);
                              setState(() {});
                            },
                            icon: Icon(Icons.delete),
                          ),
                          Switch(
                            value: tasklar[index]['isDone'],
                            onChanged: (v) {},
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
