class Cuaca {
  const Cuaca({
    required this.suhu,
    required this.deskripsi,
    required this.ikon,
    required this.kelembapan,
    required this.kecepatanAngin,
  });

  final double suhu, kecepatanAngin;
  final String deskripsi, ikon;
  final int kelembapan;

  factory Cuaca.fromJson(Map<String, dynamic> j) => Cuaca(
    suhu: (j['main']['temp'] as num).toDouble(),
    deskripsi: j['weather'][0]['description'] as String,
    ikon: j['weather'][0]['icon'] as String,
    kelembapan: j['main']['humidity'] as int,
    kecepatanAngin: (j['wind']['speed'] as num).toDouble(),
  );
}
