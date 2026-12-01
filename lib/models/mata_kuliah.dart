class MataKuliah {
  final String id;
  final String kode;
  final String namaMk;
  final int sks;
  final int semester;
  final String dosenPengampu;

  const MataKuliah({
    required this.id,
    required this.kode,
    required this.namaMk,
    required this.sks,
    required this.semester,
    required this.dosenPengampu,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'kode': kode,
      'namaMk': namaMk,
      'sks': sks,
      'semester': semester,
      'dosenPengampu': dosenPengampu,
    };
  }

  factory MataKuliah.fromMap(Map<String, dynamic> map) {
    return MataKuliah(
      id: map['id'].toString(),
      kode: map['kode'].toString(),
      namaMk: map['namaMk'].toString(),
      sks: (map['sks'] as num).toInt(),
      semester: (map['semester'] as num).toInt(),
      dosenPengampu: map['dosenPengampu'].toString(),
    );
  }
}