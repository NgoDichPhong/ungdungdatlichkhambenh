import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/admission.dart';
import '../services/admission_storage.dart';
import 'admission_detail_screen.dart';

class AdmissionHistoryScreen extends StatefulWidget {
  const AdmissionHistoryScreen({super.key});

  @override
  State<AdmissionHistoryScreen> createState() =>
      _AdmissionHistoryScreenState();
}

class _AdmissionHistoryScreenState extends State<AdmissionHistoryScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tab;

  final String _userId = FirebaseAuth.instance.currentUser!.uid;

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tab.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lịch sử nhập viện'),
        bottom: TabBar(
          controller: _tab,
          tabs: const [
            Tab(text: 'Chờ xác nhận'),
            Tab(text: 'Đã xác nhận'),
            Tab(text: 'Đã huỷ'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tab,
        children: const [
          _AdmissionList(status: AdmissionStatus.pending),
          _AdmissionList(status: AdmissionStatus.confirmed),
          _AdmissionList(status: AdmissionStatus.cancelled),
        ],
      ),
    );
  }
}

/// ================== LIST WIDGET ==================
class _AdmissionList extends StatelessWidget {
  final AdmissionStatus status;

  const _AdmissionList({required this.status});

  @override
  Widget build(BuildContext context) {
    final userId = FirebaseAuth.instance.currentUser!.uid;

    return StreamBuilder<List<Admission>>(
      stream: AdmissionStorage.streamByStatus(
        userId: userId,
        status: status,
      ),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        final list = snapshot.data ?? [];

        if (list.isEmpty) {
          return const Center(child: Text('Không có dữ liệu'));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: list.length,
          itemBuilder: (_, i) {
            final a = list[i];

            return InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        AdmissionDetailScreen(admissionId: a.id!),
                  ),
                );
              },
              child: Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  title: Text(
                    a.fullName,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${a.gender} • ${a.province}'),
                      const SizedBox(height: 4),
                      Text('🩺 ${a.specialty}'),
                      Text(
                        '📅 ${a.admissionDate.day}/${a.admissionDate.month}/${a.admissionDate.year}',
                      ),
                    ],
                  ),
                  trailing: _statusChip(a.status),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _statusChip(AdmissionStatus status) {
    final map = {
      AdmissionStatus.pending: ('Chờ xác nhận', Colors.orange),
      AdmissionStatus.confirmed: ('Đã xác nhận', Colors.green),
      AdmissionStatus.cancelled: ('Đã huỷ', Colors.red),
    };

    final data = map[status]!;
    return Chip(
      label: Text(data.$1),
      backgroundColor: data.$2.withOpacity(0.15),
      labelStyle: TextStyle(color: data.$2),
    );
  }
}
