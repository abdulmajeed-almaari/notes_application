
import 'package:flutter/material.dart';
import 'package:notes_application/theame/app_theame.dart';
import 'package:notes_application/widgets/note_text_field.dart';

class AddNoteScreen extends StatefulWidget {
  final String? oldtitle;
  final String? oldconect;

  const AddNoteScreen({
    super.key,
    this.oldtitle,
    this.oldconect,
  });

  @override
  State<AddNoteScreen> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<AddNoteScreen> {
  final TextEditingController titleController =
      TextEditingController();

  final TextEditingController conectController =
      TextEditingController();

  @override
  void initState() {
    super.initState();

    titleController.text = widget.oldtitle ?? "";
    conectController.text = widget.oldconect ?? "";
  }

  @override
  void dispose() {
    titleController.dispose();
    conectController.dispose();
    super.dispose();
  }

  // حفظ الملاحظة
  void saveNote() {
    String title = titleController.text.trim();
    String conect = conectController.text.trim();

    if (title.isEmpty || conect.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("يرجى كتابة العنوان والمحتوى"),
          backgroundColor: AppTheme.primaryColor,
        ),
      );
      return;
    }

    Navigator.pop(context, {
      "title": title,
      "conect": conect,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,

      appBar: AppBar(
        title: Text(
          widget.oldtitle == null
              ? "إضافة ملاحظة"
              : "تعديل الملاحظة",
        ),
        actions: [
          IconButton(
            onPressed: saveNote,
            icon: const Icon(
              Icons.check_circle_outline,
              size: 28,
            ),
            tooltip: "حفظ الملاحظة",
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 15),

            const Text(
              "مساحة لأفكارك ✨",
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryColor,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              "اكتب ما يدور في بالك واحتفظ بأفكارك هنا.",
              style: TextStyle(
                fontSize: 14,
                color: AppTheme.hintColor,
              ),
            ),

            const SizedBox(height: 25),

            // حقل العنوان
            NoteTextField(
              title: "عنوان الملاحظة",
              hintText: "اكتب عنواناً مميزاً...",
              controller: titleController,
            ),

            const SizedBox(height: 18),

            // حقل المحتوى
            NoteTextField(
              title: "المحتوى",
              hintText: "ابدأ بكتابة ملاحظتك هنا...",
              controller: conectController,
              minLines: 12,
              maxLines: null,
            ),

            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }
}

