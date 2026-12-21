import 'package:material_ui/material_ui.dart';

import 'advisory/comparison.dart';

void main() => runApp(const ProsperiApp());

class ProsperiApp extends StatelessWidget {
  const ProsperiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Prosperi',
      theme: ThemeData(colorSchemeSeed: const Color(0xFF245845)),
      home: const ComparisonScreen(),
    );
  }
}

class ComparisonScreen extends StatefulWidget {
  const ComparisonScreen({super.key});

  @override
  State<ComparisonScreen> createState() => _ComparisonScreenState();
}

class _ComparisonScreenState extends State<ComparisonScreen> {
  AssetBundle? _bundle;
  Future<AdvisoryComparison>? _comparison;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final bundle = DefaultAssetBundle.of(context);
    if (!identical(bundle, _bundle)) {
      _bundle = bundle;
      _comparison = bundle
          .loadString(AdvisoryComparison.assetPath)
          .then(AdvisoryComparison.decode);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Prosperi')),
      body: SafeArea(
        child: FutureBuilder<AdvisoryComparison>(
          future: _comparison,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return const Center(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Text('The comparison is unavailable right now.'),
                ),
              );
            }
            if (!snapshot.hasData) {
              return const Center(
                child: CircularProgressIndicator(
                  semanticsLabel: 'Loading comparison',
                ),
              );
            }
            final comparison = snapshot.requireData;
            final textTheme = Theme.of(context).textTheme;
            return ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Text('Compare savings options', style: textTheme.headlineSmall),
                const SizedBox(height: 8),
                const Text(
                  'South Africa · Example only. Not financial or tax advice.',
                ),
                const SizedBox(height: 16),
                Text('Example contribution: ${comparison.contributionDisplay}'),
                const SizedBox(height: 16),
                for (final option in comparison.options)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(option.title, style: textTheme.titleMedium),
                          const SizedBox(height: 6),
                          Text(option.summary),
                        ],
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
