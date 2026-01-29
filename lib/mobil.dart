class mobil {
  String id;
  String nama;  
  int harga;
  int stok;
  String foto;

  mobil({
    required this.id,
    required this.nama,
    required this.harga,
    required this.stok,
    required this.foto,
  });

  factory mobil.fromJson(Map<String, dynamic> json) => mobil(
    id: json['kd_mobil'] ?? '',
    nama: json['nama'] ?? '',   
    harga: int.tryParse(json['harga'].toString()) ?? 0,
    stok: int.tryParse(json['stok'].toString()) ?? 0,
    foto: json['foto'] ?? '',
  );

  Map<String, String> toForm() => {
    'kd_mobil': id,
    'nama': nama,
    'harga': harga.toString(),
    'stok': stok.toString(),
    'foto': foto,
  };
}