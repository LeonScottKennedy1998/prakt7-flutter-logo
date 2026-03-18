class Logo {
  final String name;
  final String ticker;
  final String imageUrl;

  Logo({
    required this.name,
    required this.ticker,
    required this.imageUrl,
  });

  factory Logo.fromJson(Map<String, dynamic> json) {
    return Logo(
      name: json['name'] ?? 'Неизвестная компания',
      ticker: json['ticker'] ?? 'N/A',
      imageUrl: json['image'] ?? '',
    );
  }

  @override
  String toString() => 'Logo: $name ($ticker)';
}