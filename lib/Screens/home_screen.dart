import 'package:flutter/material.dart';
import 'package:notes_application/Screens/add_note_screen.dart';
import 'package:notes_application/Screens/database/database.dart';
import 'package:notes_application/Screens/note_details_screen.dart';
import 'package:notes_application/theame/app_theame.dart';
import 'package:notes_application/widgets/empty_notes.dart';
import 'package:notes_application/widgets/home_header.dart';
import 'package:notes_application/widgets/note_card.dart';
import 'package:notes_application/widgets/search_field.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<HomeScreen> {
  List notes = [];
  String searchText = "";

  // جلب الملاحظات من قاعدة البيانات
  Future<void> loadNote() async {
    final data = await DatabaseHelper.getnote();

    if (!mounted) return;

    setState(() {
      notes = data;
    });
  }

  @override
  void initState() {
    super.initState();
    loadNote();
  }

  // تنسيق التاريخ باللغة العربية
  String formatDate(String date) {
    final dateTime = DateTime.tryParse(date);

    if (dateTime == null) return "بدون تاريخ";

    List<String> months = [
      "يناير",
      "فبراير",
      "مارس",
      "أبريل",
      "مايو",
      "يونيو",
      "يوليو",
      "أغسطس",
      "سبتمبر",
      "أكتوبر",
      "نوفمبر",
      "ديسمبر",
    ];

    return "${dateTime.day} ${months[dateTime.month - 1]} ${dateTime.year}";
  }

  // إضافة ملاحظة
  Future<void> addNote() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AddNoteScreen(),
      ),
    );

    if (result != null) {
      await DatabaseHelper.insertnotes({
        "title": result["title"],
        "conect": result["conect"],
        "date": DateTime.now().toString(),
      });

      await loadNote();
    }
  }

  // عرض وتعديل الملاحظة
  Future<void> showNote(Map note) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => NoteDetailsScreen(
          note: note,
        ),
      ),
    );

    if (result != null) {
      await DatabaseHelper.updatenotes(
        note["id"],
        {
          "title": result["title"],
          "conect": result["conect"],
        },
      );

      await loadNote();
    }
  }

  // حذف ملاحظة
  Future<void> deleteNote(Map note) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("حذف الملاحظة"),
          content: const Text("هل تريد حذف هذه الملاحظة؟"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text("إلغاء"),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text(
                "حذف",
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );

    if (confirm == true) {
      await DatabaseHelper.deletNote(note["id"]);
      await loadNote();
    }
  }

  @override
  Widget build(BuildContext context) {
    final filteredNotes = notes.where((note) {
      final title = note["title"].toString().toLowerCase();
      final content = note["conect"].toString().toLowerCase();
      final query = searchText.toLowerCase();

      return title.contains(query) ||
          content.contains(query);
    }).toList();

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,

      // زر إضافة ملاحظة
      floatingActionButton: FloatingActionButton.extended(
        onPressed: addNote,
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text(
          "ملاحظة جديدة",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: SafeArea(
        child: Column(
          children: [
            // رأس الصفحة
            const HomeHeader(),

            const SizedBox(height: 20),

            // مربع البحث
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SearchField(
                onChanged: (value) {
                  setState(() {
                    searchText = value;
                  });
                },
              ),
            ),

            const SizedBox(height: 23),

            // عنوان الملاحظات والعدد
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "ملاحظاتي",
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textColor,
                    ),
                  ),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 13,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      "${filteredNotes.length} ملاحظة",
                      style: const TextStyle(
                        color: AppTheme.primaryColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),

            // قائمة الملاحظات
            Expanded(
              child: filteredNotes.isEmpty
                  ? EmptyNotes(
                      isSearching: searchText.isNotEmpty,
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(
                        16, 0, 16, 90,
                      ),
                      itemCount: filteredNotes.length,
                      itemBuilder: (context, index) {
                        final note = filteredNotes[index];

                        return NoteCard(
                          note: note,
                          date: note["date"] == null ||
                                  note["date"].toString().isEmpty
                              ? "بدون تاريخ"
                              : formatDate(
                                  note["date"].toString(),
                                ),
                          onTap: () => showNote(note),
                          onEdit: () => showNote(note),
                          onDelete: () => deleteNote(note),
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

