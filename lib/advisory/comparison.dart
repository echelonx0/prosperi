import 'dart:convert';

final class ComparisonOption {
  const ComparisonOption({
    required this.id,
    required this.title,
    required this.summary,
  });

  final String id;
  final String title;
  final String summary;
}

/// The demo response shared with the web app. It contains no rates or advice.
final class AdvisoryComparison {
  const AdvisoryComparison._({
    required this.contributionMinor,
    required this.options,
  });

  static const assetPath = 'assets/advisory-comparison-v1.json';
  static const contractVersion = '1.0.0';
  static const maxSafeMinor = 9007199254740991;
  static const optionIds = {
    'retirement_annuity',
    'tax_free_investment',
    'ordinary_savings',
  };

  final int contributionMinor;
  final List<ComparisonOption> options;

  factory AdvisoryComparison.decode(String body) {
    final data = jsonDecode(body);
    if (data is! Map<String, dynamic> ||
        data['contractVersion'] != contractVersion ||
        data['jurisdiction'] != 'ZA' ||
        data['currency'] != 'ZAR' ||
        data['mode'] != 'illustrative') {
      throw const FormatException('Unsupported comparison contract');
    }
    final contribution = data['contributionMinor'];
    if (contribution is! int ||
        contribution < 0 ||
        contribution > maxSafeMinor) {
      throw const FormatException('Invalid contribution');
    }

    final rawOptions = data['options'];
    if (rawOptions is! List || rawOptions.length != optionIds.length) {
      throw const FormatException('Missing comparison options');
    }
    final seen = <String>{};
    final options = <ComparisonOption>[];
    for (final row in rawOptions) {
      if (row is! Map<String, dynamic>) {
        throw const FormatException('Invalid comparison option');
      }
      final id = row['id'];
      final title = row['title'];
      final summary = row['summary'];
      if (id is! String ||
          !optionIds.contains(id) ||
          !seen.add(id) ||
          title is! String ||
          title.trim().isEmpty ||
          summary is! String ||
          summary.trim().isEmpty) {
        throw const FormatException('Invalid comparison option');
      }
      options.add(ComparisonOption(id: id, title: title, summary: summary));
    }
    return AdvisoryComparison._(
      contributionMinor: contribution,
      options: List.unmodifiable(options),
    );
  }

  String get contributionDisplay {
    final whole = (contributionMinor ~/ 100).toString();
    final remainder = (contributionMinor % 100).toString().padLeft(2, '0');
    final grouped = whole.replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (_) => ',',
    );
    return 'R$grouped.$remainder';
  }
}
