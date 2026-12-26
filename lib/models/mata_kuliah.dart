class MataKuliah {
  final int? id;
  final String kode;
  final String namaMk;
  final int sks;
  final int semester;
  final String dosenPengampu;

  MataKuliah({
    this.id,
    required this.kode,
    required this.namaMk,
    required this.sks,
    required this.semester,
    required this.dosenPengampu,
  });

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'kode': kode,
      'namaMk': namaMk,
      'sks': sks,
      'semester': semester,
      'dosenPengampu': dosenPengampu,
    };
  }

  factory MataKuliah.fromMap(Map<String, dynamic> map) {
    return MataKuliah(
      id: map['id'] as int?,
      kode: map['kode'] as String,
      namaMk: map['namaMk'] as String,
      sks: map['sks'] as int,
      semester: map['semester'] as int,
      dosenPengampu: map['dosenPengampu'] as String,
    );
  }
}
