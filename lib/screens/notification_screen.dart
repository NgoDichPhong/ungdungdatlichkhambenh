import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../data/news_data.dart';
import 'news_detail_screen.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final _auth = FirebaseAuth.instance;
  final _firestore = FirebaseFirestore.instance;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _loadReadStatus();
  }

  /// 🔹 Load trạng thái đã đọc từ Firestore
  Future<void> _loadReadStatus() async {
    final user = _auth.currentUser;
    if (user == null) return;

    final snapshot = await _firestore
        .collection('users')
        .doc(user.uid)
        .collection('read_notifications')
        .get();

    final readIds = snapshot.docs.map((e) => e.id).toSet();

    setState(() {
      for (final news in newsList) {
        if (readIds.contains(news.id)) {
          news.isRead = true;
        }
      }
    });
  }

  /// 🔹 Lưu đã đọc lên Firestore
  Future<void> _markAsRead(News news) async {
    final user = _auth.currentUser;
    if (user == null) return;

    await _firestore
        .collection('users')
        .doc(user.uid)
        .collection('read_notifications')
        .doc(news.id)
        .set({
      'readAt': FieldValue.serverTimestamp(),
    });
  }

  List<News> get unreadList =>
      newsList.where((e) => !e.isRead).toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Thông báo',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Tất cả'),
            Tab(text: 'Chưa đọc'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildList(newsList),
          _buildList(unreadList),
        ],
      ),
    );
  }

  Widget _buildList(List<News> list) {
    if (list.isEmpty) {
      return const Center(child: Text('Không có thông báo'));
    }

    return ListView.builder(
      itemCount: list.length,
      itemBuilder: (context, index) {
        final news = list[index];

        return InkWell(
          onTap: () async {
            if (!news.isRead) {
              setState(() {
                news.isRead = true;
              });
              await _markAsRead(news);
            }

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => NewsDetailScreen(news: news),
              ),
            );
          },
          child: Container(
            padding: const EdgeInsets.all(16),
            color: news.isRead
                ? Colors.white
                : Colors.blue.shade50,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 🔵 chấm chưa đọc
                Container(
                  margin: const EdgeInsets.only(top: 6),
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: news.isRead
                        ? Colors.transparent
                        : Colors.blue,
                  ),
                ),
                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        news.title.toUpperCase(),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        news.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        news.time,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
