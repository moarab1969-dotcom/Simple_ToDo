import 'package:flutter/material.dart';
import 'package:untitled42/SQL.dart';
import 'package:untitled42/home.dart';

class EditNotes extends StatefulWidget {
  final id ;
  final note;
  final title;

  const EditNotes({super.key, this.id, this.note, this.title});

  @override
  State<EditNotes> createState() => _EditNotesState();
}

class _EditNotesState extends State<EditNotes> {
  SqlDb sqlDb = SqlDb();
  GlobalKey<FormState> formstate = GlobalKey();
  TextEditingController note = TextEditingController();
  TextEditingController title = TextEditingController();
  TextEditingController color = TextEditingController();

  @override
  void initState() {
    title.text = widget.title;
    note.text = widget.note;
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("edit notes"),
        backgroundColor: Colors.blue,
        titleTextStyle: TextStyle(color: Colors.white, fontSize: 25),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Container(
        padding: EdgeInsets.all(10),
        child: ListView(
          children: [
            Form(
              key: formstate,
              child: Column(
                children: [
                  TextFormField(
                    controller: title,
                    decoration: InputDecoration(hintText: "title"),
                  ),
                  TextFormField(
                    controller: note,
                    decoration: InputDecoration(hintText: "note"),
                  ),
                  SizedBox(height: 20),
                  MaterialButton(
                    onPressed: () async {
                      int response = await sqlDb.updateData('''
                    UPDATE notes SET
                    note = "${note.text}",
                    title = "${title.text}"
                    WHERE id = ${widget.id}
                    ''');
                      print("response =====================");
                      print(response);
                      if (response > 0) {
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(builder: (context) => Home()),
                              (route) => false,
                        );
                      }
                    },
                    child: Text("edit note"),
                    color: Colors.blue,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
