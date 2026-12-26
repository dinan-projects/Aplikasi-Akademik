class Mahasiswa {
  final int? id;
  final String nim;
  final String nama;
  final String prodi;
  final int semester;
  final String email;
  final double ipk;

  Mahasiswa({
    this.id,
    required this.nim,
    required this.nama,
    required this.prodi,
    required this.semester,
    required this.email,
    required this.ipk,
  });

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'nim': nim,
      'nama': nama,
      'prodi': prodi,
      'semester': semester,
      'email': email,
      'ipk': ipk,
    };
  }

  factory Mahasiswa.fromMap(Map<String, dynamic> map) {
    return Mahasiswa(
      id: map['id'] as int?,
      nim: map['nim'] as String,
      nama: map['nama'] as String,
      prodi: map['prodi'] as String,
      semester: map['semester'] as int,
      email: map['email'] as String,
      ipk: (map['ipk'] as num).toDouble(),
    );
  }
}
