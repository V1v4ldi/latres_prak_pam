class AmiiboResponse {
  final List<Amiibo> amiibo;

  AmiiboResponse({required this.amiibo});

  factory AmiiboResponse.fromJson(Map<String, dynamic> json) {
    return AmiiboResponse(
      amiibo: List<Amiibo>.from(
        json['amiibo'].map((x) => Amiibo.fromJson(x)),
      ),
    );
  }
}

class Amiibo {
  final String amiiboSeries;
  final String character;
  final String gameSeries;
  final String head;
  final String image;
  final String name;
  final Release release;
  final String tail;
  final String type;

  Amiibo({
    required this.amiiboSeries,
    required this.character,
    required this.gameSeries,
    required this.head,
    required this.image,
    required this.name,
    required this.release,
    required this.tail,
    required this.type,
  });

  factory Amiibo.fromJson(Map<String, dynamic> json) {
    return Amiibo(
      amiiboSeries: json['amiiboSeries'],
      character: json['character'],
      gameSeries: json['gameSeries'],
      head: json['head'],
      image: json['image'],
      name: json['name'],
      release: Release.fromJson(json['release']),
      tail: json['tail'],
      type: json['type'],
    );
  }
}

class Release {
  final String? au;
  final String? eu;
  final String? jp;
  final String? na;

  Release({this.au, this.eu, this.jp, this.na});

  factory Release.fromJson(Map<String, dynamic> json) {
    return Release(
      au: json['au'],
      eu: json['eu'],
      jp: json['jp'],
      na: json['na'],
    );
  }
}