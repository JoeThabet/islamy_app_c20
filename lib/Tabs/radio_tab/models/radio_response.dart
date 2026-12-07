class RadioResponse {
  final List<RadioModel>? radios;

  RadioResponse({this.radios});

  factory RadioResponse.fromJson(Map<String, dynamic> json) {
    return RadioResponse(
      radios: (json['radios'] as List<dynamic>?)
          ?.map((e) => RadioModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'radios': radios?.map((e) => e.toJson()).toList(),
    };
  }
}

class RadioModel {
  final int? id;
  final String? name;
  final String? url;
  final String? recentDate;

  RadioModel({this.id, this.name, this.url, this.recentDate});

  factory RadioModel.fromJson(Map<String, dynamic> json) {
    return RadioModel(
      id: json['id'] as int?,
      name: json['name'] as String?,
      url: json['url'] as String?,
      recentDate: json['recent_date'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'url': url,
      'recent_date': recentDate,
    };
  }
}