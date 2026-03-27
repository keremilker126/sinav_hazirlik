class Bilgisayar {
  int? id;
  String ad;
  String ram;
  String cpu;
  String gpu;
  int disk;
  double fiyat;

  Bilgisayar({
    this.id,
    required this.ad,
    required this.ram,
    required this.cpu,
    required this.gpu,
    required this.disk,
    required this.fiyat,
  });

  factory Bilgisayar.fromJson(Map<String, dynamic> json) {
    return Bilgisayar(
      id: json['id'],
      ad: json['ad'],
      ram: json['ram'],
      cpu: json['cpu'],
      gpu: json['gpu'],
      disk: json['disk'],
      fiyat: (json['fiyat'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    final map = {
      'ad': ad,
      'ram': ram,
      'cpu': cpu,
      'gpu': gpu,
      'disk': disk,
      'fiyat': fiyat,
    };
    if (id != null) map['id'] = id!;
    return map;
  }
}