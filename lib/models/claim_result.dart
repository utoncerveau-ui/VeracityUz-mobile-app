class ClaimResult {
  final int score;
  final String status;
  final String explanation;
  final List<ClaimSource> sources;

  ClaimResult({
    required this.score,
    required this.status,
    required this.explanation,
    required this.sources,
  });

  factory ClaimResult.fromJson(Map<String, dynamic> json) {
    var sourcesJson = json['sources'] as List? ?? [];
    List<ClaimSource> sourcesList = sourcesJson
        .map((source) => ClaimSource.fromJson(source as Map<String, dynamic>))
        .toList();

    return ClaimResult(
      score: json['score'] as int? ?? 0,
      status: json['status'] as String? ?? 'Unverified',
      explanation: json['explanation'] as String? ?? '',
      sources: sourcesList,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'score': score,
      'status': status,
      'explanation': explanation,
      'sources': sources.map((source) => source.toJson()).toList(),
    };
  }
}

class ClaimSource {
  final String title;
  final String url;

  ClaimSource({required this.title, required this.url});

  factory ClaimSource.fromJson(Map<String, dynamic> json) {
    return ClaimSource(
      title: json['title'] as String? ?? '',
      url: json['url'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'title': title, 'url': url};
  }
}
