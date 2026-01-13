import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'pdf_viewer_screen.dart';
import 'personal_info_screen.dart';


class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cá nhân'),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          // ===== THÔNG TIN NGƯỜI DÙNG =====
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.blue.shade50,
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 30,
                  child: Icon(Icons.person, size: 30),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user?.email ?? 'Người dùng',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      '090****308',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          _item(
            icon: Icons.person,
            title: 'Thông tin cá nhân',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PersonalInfoScreen()),
              );
            },
          ),

          _item(
            icon: Icons.rule,
            title: 'Quy định sử dụng',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const PdfViewerScreen(
                    title: 'Quy định sử dụng',
                    assetPath: 'lib/assets/quy_dinh_su_dung.pdf',
                  ),
                ),
              );
            },
          ),


          _item(
            icon: Icons.description,
            title: 'Điều khoản dịch vụ',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const PdfViewerScreen(
                    title: 'Điều khoản dịch vụ',
                    assetPath: 'lib/assets/dieu_khoan_dich_vu.pdf',
                  ),
                ),
              );
            },
          ),


          _item(
            icon: Icons.privacy_tip_outlined,
            title: 'Chính sách bảo mật',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const PdfViewerScreen(
                    title: 'Chính sách bảo mật',
                    assetPath: 'lib/assets/chinh_sach_bao_mat.pdf',
                  ),
                ),
              );
            },
          ),

          const Divider(),

          _item(
            icon: Icons.logout,
            title: 'Đăng xuất',
            color: Colors.red,
            onTap: () async {
              final ok = await _confirmLogout(context);
              if (ok) {
                await FirebaseAuth.instance.signOut();
              }
            },
          ),
        ],
      ),
    );
  }

  // ===== ITEM CHUNG =====
  Widget _item({
    required IconData icon,
    required String title,
    Color? color,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: color ?? Colors.blue),
      title: Text(
        title,
        style: TextStyle(color: color),
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }

  // ===== CONFIRM ĐĂNG XUẤT =====
  Future<bool> _confirmLogout(BuildContext context) async {
    return await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Đăng xuất'),
        content: const Text('Bạn có chắc muốn đăng xuất không?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Huỷ'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Đăng xuất'),
          ),
        ],
      ),
    ) ??
        false;
  }
}
