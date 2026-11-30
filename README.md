# myportofolio_mobile
[![CI](https://github.com/reginadibryakerinne/myportofolio_mobile/actions/workflows/main.yaml/badge.svg)](https://github.com/reginadibryakerinne/myportofolio_mobile/actions/workflows/main.yaml)

Nama : Regina Dibrya Kerinne Purba
NPM : 2506657296
Kelas : E

Aplikasi mobile Flutter untuk portofolio pribadi, terhubung ke backend Django REST Framework.
Fitur utama: daftar dan detail Experience dan Skill (publik), serta tambah data
(terautentikasi token).

## Backend
- Repositori Django: https://github.com/reginadibryakerinne/myportofolio

| Metode | Path | Autentikasi |
|---|---|---|
| GET | `/api/v1/skill/` | Publik |
| POST | `/api/v1/skill/` | `Authorization: Token <key>` |
| GET | `/api/v1/experience/` | Publik |
| POST | `/api/v1/experience/` | `Authorization: Token <key>` |
| POST | `/api/v1/auth/token/` | Publik (username + password -> token) |
| POST | `/api/v1/auth/logout/` | `Authorization: Token <key>` |

## Setup
Prasyarat: Flutter SDK, backend Django berjalan.


```bash
git clone https://github.com/reginadibryakerinne/myportofolio_mobile.git
cd myportofolio_mobile
flutter pub get
dart run build_runner build --delete-conflicting-outputs
```

Berkas `*.g.dart` tidak ada di repositori (di-ignore), jadi perintah `build_runner`
wajib dijalankan setelah clone dan setiap kali model diubah.

Jalankan terhadap backend lokal:
```bash
# Terminal 1 (repo Django)
python manage.py runserver

# Terminal 2 (repo ini), Chrome
flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8000

# Emulator Android (default http://10.0.2.2:8000)
flutter run
```
Terhadap backend yang di-deploy:

```bash
flutter run --dart-define=API_BASE_URL=http://localhost:8000
```

CI menghasilkan APK rilis sebagai artefak `app-release-apk` pada tab Actions di GitHub.

### Tugas 7

1. Widget tree adalah struktur hierarki yang menggambarkan baagaimana setiap widget dalam Flutter disusun untuk membentuk tampilan aplikasi. Setiap widget dapat memiliki anak berupa widget lain, sehingga akan terbentuk hubungan parent (induk) dan child (anak). Parent menentukan constraint (batas ukuran) untuk child, dan child menentukan ukurannya dalam batas itu.
contoh, widget Scaffold dapat memiliki AppBar dan Body, kemudian di dalam Body terdapat widget Column yang berisi beberapa widget Text atau Card. Dengan struktur ini, Flutter dapat menyusun tampilan aplikasi secara terorganisasi dan bertingkat.

2. Beberapa widget yang digunakan dalam proyek ini:

- MaterialApp: Menjadi widget utama yang mengatur konfigurasi dasar aplikasi Flutter.
- Scaffold: Menyediakan struktur dasar halaman, seperti area konten dan AppBar.
- AppBar: Menampilkan bagian atas halaman yang biasanya berisi judul aplikasi.
- Column: Menyusun beberapa widget secara vertikal.
- Row: Menyusun beberapa widget secara horizontal.
- Text: Menampilkan tulisan atau informasi pada aplikasi.
- Icon: Menampilkan ikon untuk memperjelas fungsi atau informasi tertentu.
- Card: Membentuk tampilan informasi dalam bentuk kartu.
- Padding: Memberikan jarak antara widget dengan elemen di sekitarnya.
- InfoCard: Widget yang digunakan untuk menampilkan informasi profil pemilik portofolio, seperti NPM, nama, dan kelas.
- ItemCard: Widget yang digunakan untuk menampilkan tombol aksi portofolio dalam bentuk kartu yang dilengkapi ikon, teks, dan warna berbeda.
- SnackBar: Menampilkan pesan singkat sebagai respons ketika pengguna menekan tombol aksi.

3. MaterialApp merupakan widget yang menyediakan konfigurasi dasar untuk aplikasi Flutter yang menggunakan desain Material Design (ThemeData). Widget ini mengatur beberapa hal, seperti tema aplikasi, halaman awal, navigasi, dan konfigurasi tampilan lainnya.

MaterialApp umumnya digunakan sebagai root widget karena menjadi titik awal yang mengatur keseluruhan struktur aplikasi. Dengan menjadikannya root widget, widget-widget lain di dalam aplikasi dapat menggunakan fitur dan konfigurasi yang disediakan oleh MaterialApp, sehingga pengembangan aplikasi menjadi lebih terorganisasi dan konsisten.

4. StatelessWidget adalah widget yang tidak memiliki state atau kondisi internal yang dapat berubah selama widget digunakan. Tampilan widget ini bergantung pada data yang diberikan ketika widget dibuat. Widget ini cocok digunakan untuk komponen yang tampilannya relatif tetap dan tidak memerlukan perubahan berdasarkan interaksi pengguna (tampilan statis).

Sedangkan, StatefulWidget adalah widget yang memiliki state sehingga tampilannya dapat berubah ketika nilai state diperbarui. Perubahan tersebut biasanya dilakukan menggunakan metode setState() agar Flutter membangun ulang tampilan sesuai kondisi terbaru. Widget ini cocok digunakan bila tampilan berubah akibat interaksi atau perubahan data.

5. BuildContext adalah objek yang merepresentasikan lokasi sebuah widget di dalam widget tree. Melalui BuildContext, sebuah widget dapat mengakses informasi dan fitur yang disediakan oleh widget-widget ancestor.

BuildContext penting karena digunakan Flutter untuk mengetahui posisi suatu widget dalam struktur aplikasi. Contohnya, BuildContext dapat digunakan untuk mengakses tema aplikasi melalui Theme.of(context), melakukan navigasi, atau menampilkan SnackBar menggunakan ScaffoldMessenger.of(context).

Di dalam metode build, BuildContext digunakan sebagai parameter yang memungkinkan widget mengakses informasi tersebut ketika membangun tampilannya. Dengan demikian, widget dapat menyesuaikan tampilan maupun menjalankan fungsi tertentu berdasarkan struktur aplikasi tempat widget tersebut berada.

6. Hot reload adalah fitur Flutter yang memungkinkan perubahan kode langsung diterapkan pada aplikasi tanpa harus menjalankannya ulang dari awal. Fitur ini berguna saat mengubah tampilan atau memperbaiki kode karena prosesnya lebih cepat dan state aplikasi tetap dipertahankan.

Sementara, hot restart akan menjalankan ulang aplikasi dari awal sehingga state yang sedang berjalan akan diatur ulang. Prosesnya membutuhkan waktu sedikit lebih lama dibandingkan hot reload.

Hot reload tidak cukup untuk perubahan inisialisasi (main(), nilai field final yang terinisialisasi sekali), perubahan state class (misal mengubah StatelessWidget menjadi StatefulWidget), dan perubahan global sehingga membutuhkan hot restart. Sedangkan, Full restart/rebuild diperlukan saat mengubah dependency di pubspec.yaml, konfigurasi na

### AI Disclosure Tugas 7
001 / 7 - Git Branch Management: https://chatgpt.com/s/t_6af558f72dfc8191be454a3e05678f9b
AI digunakan untuk membantu memahami penggunaan perintah Git dalam membuat branch lokal, melakukan commit, serta melakukan push perubahan dari branch lokal ke branch remote

002 / 7 - Creating a GitHub Repository: https://chatgpt.com/s/t_6af55965e34c8191958878406850d79e
AI digunakan untuk memberikan panduan membuat repository baru melalui website GitHub serta menjelaskan langkah-langkah menghubungkannya dengan proyek Flutter menggunakan Git.

003 / 7 - Using HEX Colors code with the Color Data Type: https://chatgpt.com/s/t_6af55a2254d88191b504ac83c86ca269 & https://chatgpt.com/s/t_6af55a352d1881919feff6be3d36e021 
AI digunakan untuk memahami cara mengganti warna widget Flutter menggunakan kode HEX serta fungsi penggunaan keyword const pada Flutter.

### Tugas 8
1. Perbedaan Navigator.push(), pushReplacement(), dan pop()
   - Navigator.push() menambahkan halaman baru di atas tumpukan (stack) route. Halaman sebelumnya tetap tersimpan di bawahnya, sehingga pengguna bisa kembali menggunakan tombol kembali bawaan perangkat.
   - Navigator.pushReplacement() mengganti halaman yang sedang tampil dengan halaman baru. Halaman lama dibuang dari stack, sehingga tidak ada halaman di bawahnya yang bisa dikembalikan lewat tombol kembali.
    - Navigator.pop() membuang halaman teratas dari stack dan kembali ke halaman di bawahnya. Di proyek ini pop() juga dipakai untuk menutup AlertDialog.

    Untuk membuka formulir dari kartu aksi, saya menggunakan Navigator.push() di widget ItemCard, supaya halaman utama tetap ada di bawah formulir dan pengguna bisa kembali dengan tombol kembali bawaan perangkat atau browser.

    Opsi Home di drawer memakai Navigator.pushReplacement() dengan MaterialPageRoute ke MyHomePage(). Halaman formulir yang sedang tampil diganti halaman utama, sehingga pengguna kembali ke halaman utama tanpa menumpuk halaman baru di stack. Drawer memakai pushReplacement agar perpindahan antarmenu tidak membuat stack terus bertambah.

 2.  Scaffold menyediakan kerangka standar halaman (AppBar di atas, body, dan drawer di samping). Setiap halaman (drawer, form Experience, form Skill) memakai kerangka yang sama, sehingga posisi judul, ikon hamburger, dan area konten selalu seragam. LeftDrawer dibuat sekali di lib/widgets/left_drawer.dart lalu dipakai ulang di semua halaman lewat properti drawer: const LeftDrawer(), sehingga navigasi konsisten dan tidak ditulis berulang.
   
Contoh penggunaan warna tema di lebih dari satu halaman: warna utama portofolio (indigo) didefinisikan sekali lewat ColorScheme.fromSeed(seedColor: Colors.indigo) di main.dart, lalu dipakai oleh AppBar di halaman menu, AppBar di kedua halaman form, tombol Save, dan header drawer (Theme.of(context).colorScheme.primary). Jika warna tema diubah di satu tempat, semua halaman ikut berubah.

3. Formulir disusun dalam Column yang berisi Padding dan TextFormField/DropdownButtonFormField berurutan dari atas ke bawah, karena formulir adalah daftar isian yang dibaca vertikal. Padding memberi jarak 8 piksel di sekeliling setiap kolom agar tidak menempel satu sama lain dan area sentuhnya lebih nyaman. SingleChildScrollView membungkus Column agar isi formulir bisa digulir ketika ruang layar terbatas, misalnya di layar ponsel yang sempit atau saat papan ketik muncul dan menutupi sebagian layar. Tanpa penggulir, Column yang lebih tinggi dari layar akan overflow (muncul garis kuning-hitam) dan tombol Save bisa tidak terjangkau. Di halaman menu, SingleChildScrollView juga dipakai agar grid kartu tidak overflow di layar lebar.

4. Peran GlobalKey<FormState>, validator, dan validate()
   - GlobalKey<FormState> dipasang pada widget Form sebagai pegangan untuk mengakses FormState dari luar widget Form, sehingga tombol Save bisa memicu validasi dan reset().
   - validator adalah fungsi pada setiap TextFormField yang memeriksa isinya. Fungsi mengembalikan teks pesan error jika isian tidak valid.
   - validate() dipanggil saat tombol Save ditekan. Ia menjalankan seluruh validator di dalam form, menampilkan pesan error merah pada kolom yang tidak valid, dan mengembalikan true hanya jika semua isian valid. Dialog ringkasan hanya ditampilkan jika hasilnya true.

   Contoh nilai yang ditolak: nama skill yang hanya berisi spasi (`"   "`). Validator memakai value.trim().isEmpty, sehingga isian tersebut ditolak sebagai kosong. Contoh lain: URL abc ditolak karena tidak diawali http/https dan tidak punya host.

   Memilih jenis input atau papan ketik saja belum cukup karena itu hanya memberi petunjuk, bukan aturan. keyboardType: TextInputType.url hanya mengubah tampilan papan ketik, tetapi pengguna tetap bisa mengetik teks apa pun, menempelnya dari clipboard, atau mengisi spasi saja. Papan ketik juga tidak ada di semua perangkat (misalnya Chrome desktop dengan keyboard fisik). Karena itu aturan data tetap harus diperiksa lewat validator.
   
### AI Disclosure Tugas 8
004 / 8 - Implementasi Warna Tema pada Drawer Header : https://chatgpt.com/s/t_6b02fb02d0a081918c450a75632c6800
digunakan untuk membantu memahami cara menerapkan warna tema aplikasi pada widget DrawerHeader di Flutter. AI juga membantu memberikan arahan terkait penggunaan Theme.of(context).colorScheme.primary agar warna pada Drawer mengikuti tema utama aplikasi secara konsisten. 

005 / 8 - Penyusunan Skenario Pengujian Manual Aplikasi Flutte : https://chatgpt.com/s/t_6b02fb86fa8081918df213ee1cfc4ccc
digunakan untuk membantu menyusun skenario pengujian manual (manual testing) pada aplikasi Flutter, meliputi pengujian navigasi melalui kartu aksi dan Drawer, validasi input formulir Skill dan Experience, proses penyimpanan data, serta pengujian tampilan pada ukuran layar ponsel.

006 / 8 - Pemahaman Navigasi Menggunakan Navigator.push() : https://chatgpt.com/s/t_6b02fc2206c48191815ce213a13d5701
digunakan untuk membantu memahami konsep penggunaan Navigator.push() dalam navigasi Flutter, khususnya terkait cara membuka halaman formulir melalui kartu aksi dan mekanisme kembali ke halaman utama menggunakan tombol Back bawaan perangkat.

### Tugas 9
1. Jika mengirim atau membaca Map<String, dynamic> mentah langsung dari widget, nama kunci JSON harus ditulis manual sebagai string di banyak tempat. Salah ketik tidak akan terdeteksi oleh compiler dan baru bermasalah saat aplikasi berjalan. Dengan @JsonSerializable(fieldRename: FieldRename.snake), field camelCase di Dart (misalnya categoryDisplay) otomatis dipetakan ke kunci snake_case milik DRF (category_display), dan kodenya dihasilkan oleh build_runner sehingga tipe datanya diperiksa saat kompilasi. Sedangkan @JsonKey(includeToJson: false) membuat field yang ditentukan server tidak ikut terkirim pada body POST.

   Contoh bug yang dicegah pada model Skill: API mengirim category_display, star_count, dan is_starred. Jika dibaca manual dengan json['categoryDisplay'], hasilnya null tanpa pesan error dan baru bermasalah ketika ditampilkan di layar. Selain itu, tanpa includeToJson: false, field id, category_display, dan star_count ikut terkirim saat POST padahal nilainya ditentukan oleh Django.

2. Method build() bisa dipanggil berkali-kali, misalnya karena setState(), perubahan tema, atau papan ketik yang muncul. Jika getSkills() dipanggil langsung di dalam build(), setiap pembangunan ulang akan membuat Future baru sehingga permintaan HTTP terkirim berulang dan FutureBuilder kembali ke kondisi loading. Dengan membuat Future di initState(), permintaan hanya dikirim sekali ketika layar dibuat, dan pemuatan ulang hanya terjadi saat _reload() dipanggil lewat tombol Retry, RefreshIndicator, atau tombol refresh.

   ApiClient sebaiknya melempar ApiException karena nilai null menghilangkan informasi. Pemanggil tidak bisa membedakan status 401 (token ditolak dan harus login ulang), 400 (data tidak valid), atau 500 (server bermasalah). ApiException membawa statusCode dan pesan, sehingga pemanggil dipaksa menanganinya: layar daftar menampilkan pesan error dengan tombol Retry, sedangkan form Skill menampilkan SnackBar dan pada status 401 menghapus sesi lalu meminta login ulang.

3. SessionAuthentication memakai cookie sessionid yang dikirim otomatis oleh browser dan state login disimpan di server. Untuk request yang mengubah data, Django juga membutuhkan token CSRF. Cara ini cocok untuk halaman web Django. TokenAuthentication memakai header Authorization: Token <key> yang harus dikirim secara eksplisit oleh klien, tidak bergantung pada cookie, dan tidak membutuhkan CSRF. Token juga bisa dicabut dengan menghapusnya, misalnya lewat endpoint logout.

   myportfolio_mobile memakai TokenAuthentication karena aplikasi mobile tidak mengelola cookie seperti browser, sedangkan SessionAuthentication tetap diaktifkan agar halaman web Django, AJAX dari tutorial sebelumnya, Django Admin, dan browsable API tetap berfungsi. TokenAuthentication diletakkan lebih dulu di DEFAULT_AUTHENTICATION_CLASSES agar request tanpa token yang valid dijawab dengan 401, bukan 403.

4. Pada main.yaml, job build memakai workflow VeryGoodOpenSource/very_good_workflows (flutter_package.yml@v2). Di balik layar, workflow ini menyiapkan Flutter, menjalankan flutter pub get dan perintah setup (build_runner), memeriksa pemformatan dengan dart format, menjalankan analisis statis dengan flutter analyze, menjalankan pengujian beserta coverage, lalu memeriksa min_coverage yang saya atur ke 0. Job build_apk memakai needs: build sehingga hanya berjalan jika job build berhasil. Job ini melakukan checkout, menyiapkan Flutter, menjalankan pub get dan build_runner, membangun APK dengan flutter build apk --release, lalu mengunggah app-release.apk sebagai artefak app-release-apk.

   Berkas *.g.dart dimasukkan ke .gitignore karena berkas tersebut adalah hasil turunan dari kode model. Jika di-commit, berkas itu mudah tidak sinkron dengan model, menimbulkan konflik saat merge, dan memperbesar diff. CI tetap bisa menganalisis dan membangun aplikasi karena berkas tersebut dibuat ulang oleh build_runner pada langkah setup sebelum analisis dan build dijalankan.

### AI Disclosure Tugas 9
007 / 9 - Troubleshooting dan Perbaikan Fitur Skill pada Flutter : https://chatgpt.com/s/t_6b0d47c318b08191b91c8d30363d235f
digunakan untuk membantu mengidentifikasi kemungkinan penyebab data Skill yang baru ditambahkan tidak muncul pada halaman daftar Skills di aplikasi Flutter. AI memberikan panduan untuk memeriksa keberhasilan penyimpanan data melalui API Django, memahami HTTP response status, serta mengidentifikasi kemungkinan masalah pada proses pengambilan ulang dan pembaruan data di Flutter. 

008 / 9 - Troubleshooting Koneksi API Django dan Flutter : 
https://chatgpt.com/s/t_6b0d49cb60d481918868fe0ea21491dd 
digunakan untuk membantu menganalisis masalah koneksi antara aplikasi Flutter dan server Django yang menyebabkan data Skills gagal dimuat. AI memberikan panduan pemeriksaan log server, konfigurasi alamat API menggunakan --dart-define, pengaturan CORS pada Django, serta identifikasi kesalahan pada proses parsing JSON.