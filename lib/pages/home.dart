import 'package:flutter/material.dart';
import '../models/buku.dart';
import '../widgets/book_item_list.dart';
import '../widgets/book_item_grid.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool isGrid = false;

  @override
  Widget build(BuildContext context) {
    final List<String> books = [
      'My Kisah',
      '10 Dosa Besar Soeharto',
      'Babi Ngesot: Datang Tak Diundang, Pulang Tak Berkutang',
      'Cado-Cado: Catatan Dodol Calon Dokter',
      'Nanti Kita Cerita Tentang Hari Ini',
    ];

    final List<String> descriptions = [
      'Meskipun letaknya berdekatan, SMA Negeri Chidori dan Akademi Swasta Kikyo khusus perempuan seolah berada di dua dunia yang berbeda. Akademi Kikyo dikenal memiliki reputasi yang sempurna dan mayoritas siswanya berasal dari keluarga kaya, sementara Chidori dipenuhi oleh murid-murid nakal yang dianggap bodoh. Seluruh siswa Kikyo menyimpan kebencian mendalam terhadap tetangga mereka dari Chidori.\n\nRintarou Tsumugi, seorang siswa Chidori berusia enam belas tahun, sering dijauhi orang karena wajahnya yang terlihat menyeramkan. Namun, Rintarou tidak terlalu mempedulikannya, karena ia sudah merasa cukup dengan teman-teman dekatnya. Meski begitu, ada satu hal yang belum ia ceritakan kepada mereka: sesekali, ia membantu di toko kue milik keluarganya.\n\nSuatu hari saat bekerja, Rintarou melihat seorang pelanggan duduk di meja, namun gadis itu pergi sebelum ia sempat berbicara dengannya. Keesokan harinya, ia menerima permintaan maaf dari gadis tersebut, Kaoruko Waguri, yang menjelaskan bahwa ia bukan kabur karena penampilan Rintarou, dan justru percaya bahwa Rintarou adalah orang yang baik hati. Meski Rintarou belum terbiasa dengan kepribadian cerah Kaoruko, ia mulai menantikan persahabatan dengan gadis itu. Sayangnya, ada satu rintangan besar yang menghadang: Kaoruko adalah siswa Kikyo!',
      '10 Dosa Besar Soeharto” merupakan sebuah karya yang mengupas kepemimpinan mantan Presiden Indonesia, Soeharto. Buku ini menyajikan analisis kritis terhadap periode panjang pemerintahannya, mengidentifikasi dan mengulas sepuluh isu utama yang dikaitkan dengan kebijakan, politik, dan dampaknya terhadap masyarakat.',
      'Babi Ngesot: Datang Tak Diundang, Pulang Tak Berkutang adalah kumpulan cerita pendek pengalaman pribadi Raditya Dika. Buku ini berisi tujuh belas cerita aneh-tapi-nyata Raditya, termasuk digencet kakak kelas, dihantui setan rambut poni, sampai perjuangan menyelamatkan keteknya yang sedang "sakit".\n\nDiterbitkan pada tahun 2008 dengan 240 halaman, kisah-kisah ini melanjutkan gaya khas Raditya yang absurd dan humoris.',
      'Dalam buku Cado-Cado: Catatan Dodol Calon Dokter, pembaca diajak mengikuti 14 pengalaman lucu Riva selama menjalani koass. Dari masuk ke ruangan pasien gangguan jiwa hingga merawat pasien waria, cerita-cerita ini menampilkan perjalanan lucu sekaligus menegangkan.',
      'Nanti Kita Cerita Tentang Hari Ini (NKCTHI) adalah novel karya Marchella FP. Buku ini mengisahkan Awan, seorang wanita berusia 27 tahun yang berjuang menghadapi konflik internal keluarga dan masa depannya. Kisah ini penuh pesan emosional yang menenangkan dan sering direkomendasikan bagi pembaca yang sedang sedih atau gelisah.',
    ];

    final List<String> images = [
      'assets/images/my.png',
      'assets/images/top10.png',
      'assets/images/b2.png',
      'assets/images/cado_cado.png',
      'assets/images/cerita.png',
    ];

    final List<String> penulis = [
      'Saka Mikami',
      'Gak tau',
      'Raditya Dika',
      'Ferdiriva Hamzah',
      'Marchella FP',
    ];

    final List<Buku> daftarBuku = List.generate(
      books.length,
      (i) => Buku(
        judul: books[i],
        penulis: penulis[i],
        gambar: images[i],
        deskripsi: descriptions[i],
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Buku"),
      ),

      body: Column(
        children: [
          Container(
            color: Colors.purple.withOpacity(0.05),
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    setState(() => isGrid = false);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: !isGrid
                          ? Colors.purple.withOpacity(0.2)
                          : Colors.transparent,
                    ),
                    child: Row(
                      children: const [
                        Icon(Icons.list),
                        SizedBox(width: 6),
                        Text("List View"),
                      ],
                    ),
                  ),
                ),

                const SizedBox(width: 20),

                GestureDetector(
                  onTap: () {
                    setState(() => isGrid = true);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: isGrid
                          ? Colors.purple.withOpacity(0.2)
                          : Colors.transparent,
                    ),
                    child: Row(
                      children: const [
                        Icon(Icons.grid_view),
                        SizedBox(width: 6),
                        Text("Grid View"),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: isGrid
                ? GridView.builder(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.65,
                    ),
                    itemCount: daftarBuku.length,
                    itemBuilder: (context, index) =>
                        BookItemGrid(buku: daftarBuku[index]),
                  )
                : ListView.builder(
                    itemCount: daftarBuku.length,
                    itemBuilder: (context, index) =>
                        BookItemList(buku: daftarBuku[index]),
                  ),
          ),
        ],
      ),
    );
  }
}
