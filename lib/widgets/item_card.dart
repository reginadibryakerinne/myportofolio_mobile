import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/screens/experience_form.dart';
import 'package:myportofolio_mobile/screens/experience_list_screen.dart';
import 'package:myportofolio_mobile/screens/menu.dart';
import 'package:myportofolio_mobile/screens/skill_form.dart';
import 'package:myportofolio_mobile/screens/skill_list_screen.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:myportofolio_mobile/widgets/auth_guard.dart';
import 'package:provider/provider.dart';

class ItemCard extends StatelessWidget {
  final ItemHomepage item;

  const ItemCard(this.item, {super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      // Menggunakan warna yang ditentukan pada masing-masing item.
      color: item.color,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        // Aksi ketika kartu ditekan oleh pengguna.
        onTap: () async {
          final messenger = ScaffoldMessenger.of(context);
          final navigator = Navigator.of(context);
          final authState = context.read<AuthState>();

          void showMessage(String text) {
            messenger
              ..hideCurrentSnackBar()
              ..showSnackBar(SnackBar(content: Text(text)));
          }

          // Logout: hapus token lalu tampilkan SnackBar.
          if (item.name == "Logout") {
            if (!authState.isLoggedIn) {
              showMessage("Kamu belum login.");
              return;
            }
            await authState.logout();
            showMessage("Logout berhasil.");
            return;
          }

          // SnackBar untuk setiap kartu lain sebelum berpindah halaman.
          showMessage("Kamu telah menekan tombol ${item.name}!");

          switch (item.name) {
            // Daftar bersifat publik, tidak perlu login.
            case "Lihat Experience":
              navigator.push(
                MaterialPageRoute(
                  builder: (context) => const ExperienceListScreen(),
                ),
              );
            case "Lihat Skill":
              navigator.push(
                MaterialPageRoute(
                  builder: (context) => const SkillListScreen(),
                ),
              );
            // Form tambah data wajib login.
            case "Tambah Experience":
              final loggedIn = await ensureLoggedIn(context);
              if (!loggedIn) return;
              navigator.push(
                MaterialPageRoute(
                  builder: (context) => const ExperienceFormPage(),
                ),
              );
            case "Tambah Skill":
              final loggedIn = await ensureLoggedIn(context);
              if (!loggedIn) return;
              navigator.push(
                MaterialPageRoute(builder: (context) => const SkillFormPage()),
              );
          }
        },
        child: Container(
          padding: const EdgeInsets.all(8),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(item.icon, color: Colors.white, size: 30.0),
                const Padding(padding: EdgeInsets.all(3)),
                Text(
                  item.name,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
