import 'package:flutter/material.dart';
import 'notice_model.dart';

class NoticeDetailScreen extends StatelessWidget {
  final Notice notice;

  const NoticeDetailScreen({super.key, required this.notice});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(notice.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Date: ${notice.date}', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 16),
            Text(notice.content),
          ],
        ),
      ),
    );
  }
}
