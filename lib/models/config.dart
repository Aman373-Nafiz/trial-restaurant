class Config {
  final String baseUrlsImage;

  Config({required this.baseUrlsImage});

  factory Config.fromJson(Map<String, dynamic> j) {
    final logoFullUrl = j['logo_full_url'] as String?;

    // Safety: handle null or empty URL
    if (logoFullUrl == null || logoFullUrl.isEmpty) {
      return Config(baseUrlsImage: 'https://stackfood-admin.6amtech.com/storage/business');
    }

    final parts = logoFullUrl.split('/');
    if (parts.isNotEmpty) {
      parts.removeLast(); // remove filename
    }

    final baseLogoUrl = parts.join('/');
    return Config(baseUrlsImage: baseLogoUrl);
  }
}
