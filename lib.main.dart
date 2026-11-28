import 'package:flutter/material.dart';

void main() {
  runApp(const KarawitanApp());
}

class KarawitanApp extends StatelessWidget {
  const KarawitanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Manajemen Karawitan',
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: const Color(0xFFF5F8F5),
        useMaterial3: true,
      ),
      home: const LoginPage(),
    );
  }
}

// HALAMAN LOGIN
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final username = TextEditingController();
  final password = TextEditingController();

  void login() {
    if (username.text == 'admin' &&
        password.text == '12345') {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const DashboardPage(),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Username atau password salah!'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25),
          child: Column(
            children: [
              const Icon(
                Icons.music_note,
                size: 90,
                color: Colors.green,
              ),
              const SizedBox(height: 15),
              const Text(
                'MANAJEMEN KARAWITAN',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 30),
              TextField(
                controller: username,
                decoration: const InputDecoration(
                  labelText: 'Username',
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: password,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Password',
                  prefixIcon: Icon(Icons.lock),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 25),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: login,
                  child: const Text('LOGIN'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// HALAMAN UTAMA
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manajemen Karawitan'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const LoginPage(),
                ),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Selamat Datang!',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Text('Silakan pilih data yang ingin dikelola.'),
            const SizedBox(height: 25),

            menuCard(
              context,
              'Data Anggota',
              Icons.people,
              'Anggota',
            ),
            menuCard(
              context,
              'Data Alat Musik',
              Icons.music_note,
              'Alat Musik',
            ),
            menuCard(
              context,
              'Data Kegiatan',
              Icons.event,
              'Kegiatan',
            ),
          ],
        ),
      ),
    );
  }

  Widget menuCard(
    BuildContext context,
    String judul,
    IconData icon,
    String jenis,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      child: ListTile(
        contentPadding: const EdgeInsets.all(15),
        leading: CircleAvatar(
          backgroundColor: Colors.green.shade100,
          child: Icon(icon, color: Colors.green),
        ),
        title: Text(
          judul,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DataPage(jenis: jenis),
            ),
          );
        },
      ),
    );
  }
}

// HALAMAN CRUD
class DataPage extends StatefulWidget {
  final String jenis;

  const DataPage({super.key, required this.jenis});

  @override
  State<DataPage> createState() => _DataPageState();
}

class _DataPageState extends State<DataPage> {
  final List<Map<String, String>> data = [];

  String get kolomKedua {
    if (widget.jenis == 'Anggota') return 'Jabatan';
    if (widget.jenis == 'Alat Musik') return 'Jumlah';
    return 'Tanggal';
  }

  IconData get ikon {
    if (widget.jenis == 'Anggota') return Icons.people;
    if (widget.jenis == 'Alat Musik') return Icons.music_note;
    return Icons.event;
  }

  void bukaForm({int? index}) {
    final namaController = TextEditingController(
      text: index == null ? '' : data[index]['nama'],
    );

    final detailController = TextEditingController(
      text: index == null ? '' : data[index]['detail'],
    );

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(
            index == null
                ? 'Tambah ${widget.jenis}'
                : 'Ubah ${widget.jenis}',
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: namaController,
                decoration: InputDecoration(
                  labelText: widget.jenis == 'Anggota'
                      ? 'Nama Anggota'
                      : widget.jenis == 'Alat Musik'
                          ? 'Nama Alat Musik'
                          : 'Nama Kegiatan',
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: detailController,
                decoration: InputDecoration(
                  labelText: kolomKedua,
                  border: const OutlineInputBorder(),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                if (namaController.text.trim().isEmpty ||
                    detailController.text.trim().isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Semua kolom harus diisi!'),
                    ),
                  );
                  return;
                }

                setState(() {
                  final item = {
                    'nama': namaController.text.trim(),
                    'detail': detailController.text.trim(),
                  };

                  if (index == null) {
                    data.add(item);
                  } else {
                    data[index] = item;
                  }
                });

                Navigator.pop(dialogContext);
              },
              child: const Text('Simpan'),
            ),
          ],
        );
      },
    );
  }

  void hapusData(int index) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Hapus Data'),
          content: const Text(
            'Apakah kamu yakin ingin menghapus data ini?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                setState(() {
                  data.removeAt(index);
                });
                Navigator.pop(dialogContext);
              },
              child: const Text('Hapus'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Data ${widget.jenis}'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: data.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    ikon,
                    size: 65,
                    color: Colors.grey,
                  ),
                  const SizedBox(height: 10),
                  const Text('Belum ada data'),
                  const Text('Tekan tombol + untuk menambahkan data'),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: data.length,
              itemBuilder: (context, index) {
                return Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.green.shade100,
                      child: Icon(ikon, color: Colors.green),
                    ),
                    title: Text(
                      data[index]['nama']!,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      '$kolomKedua: ${data[index]['detail']}',
                    ),
                    trailing: PopupMenuButton<String>(
                      onSelected: (value) {
                        if (value == 'edit') {
                          bukaForm(index: index);
                        } else if (value == 'hapus') {
                          hapusData(index);
                        }
                      },
                      itemBuilder: (context) => [
                        const PopupMenuItem(
                          value: 'edit',
                          child: Text('Ubah'),
                        ),
                        const PopupMenuItem(
                          value: 'hapus',
                          child: Text('Hapus'),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        onPressed: () => bukaForm(),
        child: const Icon(Icons.add),
      ),
    );
  }
}