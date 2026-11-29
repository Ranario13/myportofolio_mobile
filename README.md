# MyPortfolio Mobile

Versi mobile dari website portofolio pribadi yang dibuat dengan Flutter. Aplikasi
menampilkan informasi pemilik, kartu aksi, drawer navigasi, dan formulir untuk
menambahkan proyek baru.

## Menjalankan Proyek

Pastikan Flutter SDK sudah terpasang, lalu jalankan perintah berikut dari
direktori utama proyek:

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run --dart-define=API_BASE_URL=http://10.0.2.2:8000
```

`API_BASE_URL` adalah URL root backend Django. Untuk Android Emulator, gunakan
`http://10.0.2.2:8000`; untuk Chrome atau perangkat fisik, gunakan alamat host
yang dapat diakses perangkat, misalnya `http://192.168.1.10:8000`.

Jalankan backend Django terlebih dahulu:

```bash
python manage.py runserver
```

Backend harus menyediakan endpoint berikut:

- `GET /api/v1/projects/`
- `POST /api/v1/projects/`
- `GET /api/v1/skills/`
- `POST /api/v1/skills/`
- `GET /api/v1/experiences/`
- `POST /api/v1/experiences/`
- `POST /api/v1/auth/token/`
- `POST /api/v1/auth/logout/`

Operasi GET bersifat publik. Operasi POST mengirim header `Authorization: Token
<token>` dan hanya dapat dilakukan setelah login.

Repository mobile: <https://github.com/Ranario13/myportofolio_mobile>

Tambahkan URL repository backend Django yang telah di-deploy pada bagian ini
sebelum pengumpulan tugas.

Untuk membuat APK release secara lokal:

```bash
flutter build apk --release --dart-define=API_BASE_URL=https://<backend-url>
```

Untuk menjalankan widget test:

```bash
flutter test test\widget_test.dart
```

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Tugas 7

1. Apa yang dimaksud dengan widget tree pada Flutter dan bagaimana hubungan induk-anak bekerja antar-widget?
Widget tree adalah struktur hierarki widget yang membentuk tampilan dan perilaku aplikasi Flutter. Widget dapat memiliki widget lain sebagai child, sehingga widget induk mengatur posisi, konfigurasi, atau konteks bagi widget anak. Contohnya, MaterialApp menjadi induk bagi halaman utama, Scaffold menjadi induk bagi AppBar dan body, sedangkan Column menjadi induk bagi beberapa widget yang disusun secara vertikal.

2. Sebutkan semua widget yang digunakan dalam proyek ini dan jelaskan fungsinya masing-masing.
Widget utama yang digunakan adalah MaterialApp untuk konfigurasi aplikasi dan tema, Scaffold untuk struktur halaman, AppBar untuk bilah aplikasi, Padding untuk memberi jarak, Column dan Row untuk menyusun widget, Center untuk memusatkan konten, Text untuk menampilkan teks, Card untuk kartu informasi, Container untuk mengatur ukuran dan padding, SizedBox untuk jarak, GridView.count untuk kisi kartu aksi, Material untuk permukaan kartu berwarna, InkWell untuk menerima interaksi sentuh, Icon untuk ikon, serta SnackBar untuk memberi umpan balik setelah tombol ditekan.

3. Apa fungsi MaterialApp dan mengapa widget ini umumnya digunakan sebagai root widget?
MaterialApp menyediakan konfigurasi dasar aplikasi berbasis Material Design, seperti tema, warna, navigasi, dan konteks aplikasi. Widget ini umum digunakan sebagai root karena menyediakan ThemeData dan layanan dasar yang dapat diwarisi oleh widget-widget di bawahnya.

4. Apa perbedaan StatelessWidget dan StatefulWidget? Kapan sebaiknya memilih masing-masing?
StatelessWidget tidak menyimpan state internal yang berubah selama widget digunakan. Widget ini sesuai untuk tampilan yang ditentukan langsung oleh input dan konfigurasi, seperti InfoCard dan ItemCard pada proyek ini. StatefulWidget memiliki objek State yang dapat berubah dan memicu pembangunan ulang tampilan, sehingga sesuai untuk fitur seperti form input, penghitung, animasi, atau data yang berubah selama aplikasi berjalan.

5. Apa itu BuildContext dan mengapa penting di Flutter?
BuildContext adalah referensi terhadap lokasi sebuah widget di dalam widget tree. Flutter menggunakannya untuk menemukan informasi dari widget induk, misalnya tema melalui Theme.of(context) dan ScaffoldMessenger untuk menampilkan SnackBar. Karena itu, BuildContext penting ketika sebuah widget perlu mengakses konfigurasi atau layanan yang disediakan oleh ancestor-nya.

6. Apa itu hot reload dan apa perbedaannya dengan hot restart?
Hot reload memasukkan perubahan kode ke aplikasi yang sedang berjalan sambil mempertahankan state aplikasi jika memungkinkan. Hot restart menjalankan ulang aplikasi dari awal dan menghapus state yang sedang tersimpan. Hot reload tidak dapat digunakan untuk semua perubahan, misalnya perubahan tertentu pada konfigurasi native, perubahan yang memerlukan inisialisasi ulang, atau kondisi ketika state lama mengganggu hasil pengujian. Dalam kondisi tersebut, gunakan hot restart atau full restart.

### AI Disclosure

Dalam pengerjaan Tugas 7, saya menggunakan Codex sebagai asisten diskusi dan pengerjaan untuk membantu memahami penerapan dasar Flutter, penggunaan widget, penyusunan widget tree, serta penerapan warna pada kartu tombol.

Bagian yang dibantu:

- Analisis struktur proyek Flutter dan pencocokan implementasi dengan checklist tugas.
- Penerapan atribut Color pada model ItemHomepage dan penggunaan warna berbeda pada setiap ItemCard.
- Pembaruan widget test untuk memverifikasi informasi pemilik, tombol portfolio, dan pesan SnackBar.

## Tugas 8

1. Jelaskan perbedaan antara Navigator.push(), Navigator.pushReplacement(), dan Navigator.pop(). Metode apa yang digunakan untuk membuka formulir dari kartu aksi? Jelaskan juga bagaimana opsi Home di drawer membawa pengguna kembali ke halaman utama.

Navigator.push() menambahkan route baru ke atas navigation stack sehingga pengguna dapat kembali ke halaman sebelumnya dengan tombol Back. Navigator.pushReplacement() mengganti route yang sedang aktif, sehingga route sebelumnya tidak menjadi tujuan Back pada posisi tersebut. Navigator.pop() menghapus route paling atas dan mengembalikan pengguna ke route sebelumnya.

Formulir dibuka dari kartu Tambah Proyek menggunakan Navigator.push() karena halaman Home perlu tetap tersedia sebagai tujuan kembali. Opsi Home pada drawer menggunakan Navigator.pushReplacement() dengan MyHomePage, sehingga halaman form diganti oleh halaman utama dan pengguna tidak menumpuk halaman Home baru pada navigation stack.

2. Bagaimana susunan Scaffold, AppBar, dan Drawer membantu menjaga struktur halaman tetap konsisten? Berikan satu contoh penggunaan warna tema portofolio di lebih dari satu halaman.

Scaffold menyediakan kerangka halaman yang konsisten, seperti area AppBar, body, dan drawer. AppBar memberi identitas dan navigasi pada bagian atas, sedangkan Drawer menyediakan menu yang sama pada Home dan halaman formulir. Warna utama diambil dari Theme.of(context).colorScheme.primary dan digunakan pada AppBar serta tombol Simpan di halaman formulir, juga pada header drawer. Dengan begitu, perubahan tema dapat diterapkan secara terpusat.

3. Mengapa tata letak tersebut dipilih untuk formulir? Jelaskan peran widget pengatur jarak dan widget penggulir ketika ruang layar terbatas.

Formulir menggunakan TextFormField, yaitu input teks yang terintegrasi dengan Form dan mendukung validator. Field ini sesuai untuk nama proyek, deskripsi, teknologi, dan tautan; kategori menggunakan DropdownButtonFormField agar pilihan tetap konsisten. Padding memberi jarak antar-input supaya mudah dibaca dan disentuh. SingleChildScrollView memungkinkan seluruh formulir, termasuk tombol Simpan, digulir pada layar kecil atau ketika keyboard menutupi sebagian layar. Padding bawahnya juga menyesuaikan viewInsets.

4. Apa peran GlobalKey<FormState>, validator, dan validate() saat tombol Simpan ditekan? Berikan satu contoh nilai yang ditolak oleh validasi dan jelaskan mengapa memilih jenis input atau papan ketik saja belum cukup.

GlobalKey<FormState> memberi akses ke state Form dari tombol Simpan. Validator memeriksa nilai setiap field dan mengembalikan pesan error jika nilai tidak sesuai. Saat tombol Simpan ditekan, validate() menjalankan seluruh validator; dialog ringkasan hanya ditampilkan jika semuanya lolos. Contohnya, field Teknologi ditolak jika kosong karena informasi tersebut diperlukan untuk menjelaskan proyek. Memilih jenis input atau keyboard hanya membantu pengguna memasukkan data, tetapi tidak menjamin field diisi atau tautan memiliki format yang valid; pemeriksaan tetap harus dilakukan oleh validator.

### AI Disclosure

Dalam pengerjaan Tugas 8, saya menggunakan Gemini sebagai asisten diskusi dan pengerjaan untuk membantu memahami penerapan navigasi Flutter, validasi formulir, layout responsif, dan pengujian widget.

Bagian yang dibantu:

- Analisis struktur proyek Flutter dan pencocokan implementasi dengan checklist Tugas 8.
- Penerapan validasi pada formulir proyek, navigasi kartu dan drawer, serta konsistensi tema aplikasi.
- Penambahan widget test untuk memverifikasi navigasi ke formulir dan validasi input kosong.

## Tugas 9

1. Mengapa kita menggunakan @JsonSerializable(fieldRename: FieldRename.snake) dan @JsonKey(includeToJson: false) alih-alih mengirim objek Map<String, dynamic> mentah langsung dari widget? Jelaskan satu bug yang dicegah atau dapat dicegah oleh pendekatan ini pada model bagianmu.

@JsonSerializable membuat proses konversi antara objek Dart dan JSON menjadi
terpusat di model, bukan tersebar di setiap widget atau service. Atribut
FieldRename.snake penting karena nama field pada backend Django menggunakan
snake_case, misalnya project_image_url dan proficiency_level, sedangkan
konvensi penamaan di Dart menggunakan camelCase. Dengan begitu, model Dart tetap
rapi tanpa mengubah format API.

@JsonKey(includeToJson: false) digunakan untuk field yang hanya perlu dibaca
dari response tetapi tidak boleh dikirim kembali saat membuat data baru, seperti
ID atau field yang dibuat otomatis oleh server. Pendekatan ini mencegah bug
ketika aplikasi mengirim id: null atau mencoba menimpa field otomatis saat
melakukan POST. Pada model Experience, misalnya, started_at dibuat otomatis
oleh Django sehingga seharusnya tidak menjadi tanggung jawab form mobile.


2. Mengapa Future yang diteruskan ke FutureBuilder harus diinisialisasi di dalam initState() alih-alih langsung di dalam build(), dan mengapa ApiClient sebaiknya melempar ApiException daripada mengembalikan null pada respons HTTP non-2xx?

Future untuk request API diinisialisasi di initState() karena method tersebut
dipanggil satu kali ketika State pertama kali dibuat. Jika Future dibuat langsung
di dalam build(), setiap perubahan state atau rebuild dapat membuat request
baru. Akibatnya, aplikasi bisa mengirim request berulang, menampilkan loading
terus-menerus, atau menghasilkan perilaku yang sulit diprediksi.

ApiClient melempar ApiException pada response non-2xx agar kegagalan tidak
dianggap sebagai data kosong yang valid. UI dapat memeriksa statusCode,
misalnya membedakan 401 untuk sesi yang kedaluwarsa dari 500 untuk masalah
server. Dengan informasi tersebut, aplikasi dapat menghapus token, meminta
login ulang, atau menampilkan pesan error yang sesuai.


3. Bandingkan SessionAuthentication milik Django (dari Tutorial 04/07) dengan TokenAuthentication milik DRF (dari Tutorial 10). Mengapa myportfolio_mobile menggunakan TokenAuthentication sementara SessionAuthentication tetap diaktifkan pada backend Django?

SessionAuthentication menyimpan status login pada session dan cookie browser.
Mekanisme ini cocok untuk website Django yang diakses melalui browser karena
browser mengirimkan cookie session secara otomatis.

TokenAuthentication menggunakan token yang dikirim secara eksplisit melalui
header Authorization: Token <token>. Cara ini lebih sesuai untuk aplikasi
Flutter karena aplikasi mobile tidak bergantung pada cookie browser. Backend
tetap dapat mengaktifkan SessionAuthentication untuk kebutuhan website Django,
sementara endpoint API digunakan oleh mobile dengan TokenAuthentication.


4. Jelaskan peran job build (very_good_workflows) dan build_apk dalam pipeline .github/workflows/main.yaml milikmu (termasuk pemeriksaan apa saja yang dijalankan very_good_workflows di balik layar). Mengapa berkas *.g.dart dimasukkan ke .gitignore meskipun CI membutuhkannya untuk menganalisis dan membangun aplikasi?

Job build menggunakan reusable workflow dari very_good_workflows untuk
menjalankan pemeriksaan standar Flutter, seperti mengambil dependency,
menjalankan code generation, formatting check, static analysis, dan test.
Pemeriksaan ini membantu menemukan error Dart, masalah lint, serta test yang
gagal sebelum perubahan digabungkan.

Job build_apk berjalan setelah job build berhasil. Job ini mengambil source
code, memasang Flutter, menjalankan code generation, membangun APK release, lalu
mengunggah app-release.apk sebagai artifact GitHub Actions. Dengan dependency
tersebut, artifact hanya dibuat dari kode yang sudah melewati pemeriksaan utama.

Berkas *.g.dart harus tersedia ketika analyzer dan compiler bekerja karena
berisi implementasi generated seperti fromJson dan toJson. Karena itu, pada
proyek ini berkas generated tidak di-ignore dan disimpan di repository. Jika
berkas tersebut di-ignore, CI masih dapat membuatnya ulang dengan
build_runner, tetapi clone biasa atau proses analisis sebelum code generation
dapat gagal atau tidak lengkap.


### AI Disclosure

Dalam pengerjaan Tugas 9, saya menggunakan Codex sebagai asisten diskusi dan
pengerjaan untuk membantu memahami integrasi backend Flutter, autentikasi token,
code generation JSON, serta workflow CI/CD.

Bagian yang dibantu:

- Analisis struktur proyek dan pencocokan implementasi dengan ketentuan Tugas 9.
- Penerapan model JSON, ApiClient, autentikasi token, serta integrasi Project,
  Skill, dan Experience.
- Pembaruan workflow GitHub Actions, dokumentasi setup, dan jawaban reflektif.
