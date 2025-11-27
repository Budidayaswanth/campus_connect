import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'notice_model.dart';
import 'notices_service.dart';

class NoticesListScreen extends StatelessWidget {
  const NoticesListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final noticesService = NoticesService();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notices'),
      ),
      body: StreamBuilder<List<Notice>>(
        stream: noticesService.getNotices(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final notices = snapshot.data ?? [];

          if (notices.isEmpty) {
            return const Center(child: Text('No notices found'));
          }

          return ListView.builder(
            itemCount: notices.length,
            itemBuilder: (context, index) {
              final notice = notices[index];
              return ListTile(
                title: Text(notice.title),
                subtitle: Text(notice.content, maxLines: 2, overflow: TextOverflow.ellipsis),
                onTap: () => context.push('/notices/${notice.id}', extra: notice),
              );
            },
          );
        },
      ),
    );
  }
}
