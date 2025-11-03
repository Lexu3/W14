import 'package:flutter/material.dart';
import '../models/job.dart';
import 'teenscreen/chat_screenT.dart';

class JobDetailScreen extends StatelessWidget {
  final Job job;

  const JobDetailScreen({super.key, required this.job});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(job.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(job.company ?? '', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(job.location ?? ''),
            const SizedBox(height: 20),
            Text(job.description ?? ''),
            const SizedBox(height: 20),
            //переход в чат
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ChatScreenT(companyName: job.company ?? ''),
                  ),
                );
              },
              child: Text('Chat with ${job.company ?? ''}'),
            ),
          ],
        ),
      ),
    );
  }
}