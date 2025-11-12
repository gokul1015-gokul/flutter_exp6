import 'package:flutter/material.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'db_helper.dart';
import 'podcast.dart';

void main() {
  // ✅ REQUIRED FOR WINDOWS / LINUX / MAC
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;

  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: PodcastApp(),
  ));
}

class PodcastApp extends StatefulWidget {
  @override
  State<PodcastApp> createState() => _PodcastAppState();
}

class _PodcastAppState extends State<PodcastApp> {
  final songController = TextEditingController();
  final urlController = TextEditingController();
  final authorController = TextEditingController();

  List<Podcast> podcastList = [];

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  void fetchData() async {
    final data = await DBHelper.instance.getPodcasts();
    setState(() {
      podcastList = data;
    });
  }

  void addData() async {
    if (songController.text.isEmpty ||
        urlController.text.isEmpty ||
        authorController.text.isEmpty) return;

    final podcast = Podcast(
      song: songController.text,
      url: urlController.text,
      author: authorController.text,
    );

    await DBHelper.instance.addPodcast(podcast);
    fetchData();

    songController.clear();
    urlController.clear();
    authorController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Health Organizer App (SQLite)"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: songController,
              decoration: InputDecoration(labelText: "Food"),
            ),
            TextField(
              controller: urlController,
              decoration: InputDecoration(labelText: "calories"),
            ),
            TextField(
              controller: authorController,
              decoration: InputDecoration(labelText: "exercise"),
            ),

            SizedBox(height: 10),

            ElevatedButton(
              onPressed: addData,
              child: Text("Health Organizer App"),
            ),

            SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: podcastList.length,
                itemBuilder: (context, index) {
                  final item = podcastList[index];
                  return Card(
                    child: ListTile(
                      leading: Icon(Icons.podcasts, color: Colors.deepPurple),
                      title: Text(item.song),
                      subtitle: Text(
                        "Author: ${item.author}\nURL: ${item.url}",
                      ),
                    ),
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
