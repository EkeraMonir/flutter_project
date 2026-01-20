import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SubjectPage extends StatefulWidget {
  const SubjectPage({super.key});

  @override
  State<SubjectPage> createState() => _SubjectPageState();
}

class _SubjectPageState extends State<SubjectPage> {
  final SupabaseClient supabase = Supabase.instance.client;
  final TextEditingController subjectController = TextEditingController();

  Future<List<Map<String, dynamic>>> fetchSubjects() async {
    final user = supabase.auth.currentUser!;
    final data = await supabase
        .from('subjects')
        .select()
        .eq('user_id', user.id)
        .order('created_at');
    return List<Map<String, dynamic>>.from(data);
  }

  Future<void> addSubject() async {
    try {
      final user = supabase.auth.currentUser!;
      await supabase
      .from('subjects')
      .insert({
        'name': subjectController.text.trim(),
        'user_id': user.id,
      });
      subjectController.clear();
      setState(() {}
      );
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
            SnackBar(content: Text("Add failed: $e")));
    }
  }

  Future<void> updateSubject(String id) async {
    try {
      await supabase
          .from('subjects')
          .update({'name': subjectController.text.trim()})
          .eq('id', id);
      subjectController.clear();
      setState(() {}
      );
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
            SnackBar(content: Text("Update failed: $e")));
    }
  }

  Future<void> deleteSubject(String id) async {
    try {
      await supabase
      .from('subjects')
      .delete()
      .eq('id', id);
      setState(() {}
      );
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
            SnackBar(content: Text("Delete failed: $e")));
    }
  }

  @override
void dispose() {
  subjectController.dispose();
  super.dispose();
}


  void subjectDialog({String? id, String? oldName}) {
    if (oldName != null) subjectController.text = oldName;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(id == null ? "Add Subject" : "Edit Subject"),
        content: TextField(
          controller: subjectController,
          decoration:  InputDecoration(hintText: "Subject name"),
        ),
        actions: [
          TextButton(
            onPressed: () {
              subjectController.clear();
              Navigator.pop(context);
            },
            child:  Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () async {
              if (subjectController.text.trim().isEmpty) return;
              id == null ? await addSubject() : await updateSubject(id);
              Navigator.pop(context);
            },
            child: Text(id == null ? "Add" : "Update"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Subjects"),
        backgroundColor: Colors.indigo[200],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.indigo[200],
        onPressed: () => subjectDialog(),
        child:  Icon(Icons.add),
      ),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: fetchSubjects(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return  Center(
              child: CircularProgressIndicator());
          }

          final subjects = snapshot.data!;
          if (subjects.isEmpty) {
            return  Center(
              child: Text("No subjects found"));
          }

          return ListView.builder(
            itemCount: subjects.length,
            itemBuilder: (context, index) {
              final subject = subjects[index];

              return Card(
                color: Colors.purple[100],
                margin:  EdgeInsets.all(10),
                child: ListTile(
                  leading:  Icon(Icons.book),
                  title: Text(subject['name']),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(Icons.edit, size: 20),
                        onPressed: () => subjectDialog(
                          id: subject['id'],
                          oldName: subject['name'],
                        ),
                      ),
                      IconButton(
                        icon:  Icon(Icons.delete, color: Colors.red, size: 20),
                        onPressed: () => deleteSubject(subject['id']),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
