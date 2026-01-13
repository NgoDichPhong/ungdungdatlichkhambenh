import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/booking.dart';
import '../services/booking_storage.dart';
import 'booking_result_screen.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lịch sử khám bệnh'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Đặt khám'),
            Tab(text: 'Đã khám'),
            Tab(text: 'Đã huỷ'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          _BookingList(status: BookingStatus.pending),
          _BookingList(status: BookingStatus.confirmed),
          _BookingList(status: BookingStatus.cancelled),
        ],
      ),
    );
  }
}

/// =========================================================
/// ================== BOOKING LIST =========================
/// =========================================================

class _BookingList extends StatelessWidget {
  final BookingStatus status;

  const _BookingList({required this.status});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return const Center(child: CircularProgressIndicator());
    }

    return StreamBuilder<List<Booking>>(
      stream: BookingStorage.streamByStatus(
        userId: user.uid,
        status: status,
      ),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(child: Text('Lỗi: ${snapshot.error}'));
        }

        final bookings = snapshot.data ?? [];

        if (bookings.isEmpty) {
          return const Center(child: Text('Không có lịch khám'));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: bookings.length,
          itemBuilder: (_, index) {
            final b = bookings[index];

            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                title: Text(
                  b.fullName,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${b.specialty} – ${b.doctor}'),
                    const SizedBox(height: 4),
                    Text(
                      '📅 ${b.date.day}/${b.date.month}/${b.date.year} | ⏰ ${b.time}',
                    ),
                  ],
                ),
                trailing: _buildTrailing(context, b),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          BookingResultScreen(bookingId: b.id!),
                    ),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }

  /// ================== TRAILING ==================
  Widget _buildTrailing(BuildContext context, Booking b) {
    if (b.status == BookingStatus.pending) {
      return TextButton(
        onPressed: () async {
          await BookingStorage.cancelBooking(b.id!);
        },
        child: const Text(
          'Huỷ',
          style: TextStyle(color: Colors.red),
        ),
      );
    }

    return const Icon(Icons.chevron_right);
  }
}
