import '../models/mahasiswa.dart';
import '../models/mata_kuliah.dart';

class AkademikService {
  static List<Mahasiswa> ambilDataAwalMahasiswa() {
    return [
      Mahasiswa(
        nama: 'Andi Saputra',
        nim: '701240101',
        prodi: 'Sistem Informasi',
        semester: 5,
        email: 'andi@gmail.com',
        ipk: 3.75,
      ),
      Mahasiswa(
        nama: 'Siti Aisyah',
        nim: '701240102',
        prodi: 'Sistem Informasi',
        semester: 5,
        email: 'siti@gmail.com',
        ipk: 3.85,
      ),
      Mahasiswa(
        nama: 'Muhammad Rizki',
        nim: '701240103',
        prodi: 'Sistem Informasi',
        semester: 5,
        email: 'rizki@gmail.com',
        ipk: 3.65,
      ),
    ];
  }

  static List<MataKuliah> ambilDataAwalMataKuliah() {
    return [
      MataKuliah(
        kode: 'SI501',
        namaMk: 'Pemrograman Mobile',
        sks: 3,
        semester: 5,
        dosenPengampu: 'Ahmad Nasukha',
      ),
      MataKuliah(
        kode: 'SI502',
        namaMk: 'Rekayasa Perangkat Lunak',
        sks: 3,
        semester: 5,
        dosenPengampu: 'Dosen RPL',
      ),
      MataKuliah(
        kode: 'SI503',
        namaMk: 'Basis Data',
        sks: 3,
        semester: 5,
        dosenPengampu: 'Dosen Basis Data',
      ),
    ];
  }
}
