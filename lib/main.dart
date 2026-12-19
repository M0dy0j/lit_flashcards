import 'dart:math';

import 'package:material_ui/material_ui.dart';

import 'src/terms.dart';

void main() {
  runApp(const FlashcardsApp());
}

class FlashcardsApp extends StatelessWidget {
  const FlashcardsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Literature Flashcards',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: const DeckScreen(),
    );
  }
}

/// Shows one card at a time. Tap to flip, then mark it known or still learning.
class DeckScreen extends StatefulWidget {
  const DeckScreen({super.key, this.random});

  final Random? random;

  @override
  State<DeckScreen> createState() => _DeckScreenState();
}

class _DeckScreenState extends State<DeckScreen> {
  String? _topic; // null means all topics
  late List<Term> _deck;
  final Set<String> _known = {};
  int _index = 0;
  bool _flipped = false;

  @override
  void initState() {
    super.initState();
    _buildDeck();
  }

  void _buildDeck({bool shuffle = false}) {
    _deck = terms
        .where((t) => _topic == null || t.topic == _topic)
        .where((t) => !_known.contains(t.word))
        .toList();
    if (shuffle) _deck.shuffle(widget.random ?? Random());
    _index = 0;
    _flipped = false;
  }

  void _answer(bool knewIt) {
    setState(() {
      if (knewIt) _known.add(_deck[_index].word);
      _flipped = false;
      _index++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final total = terms
        .where((t) => _topic == null || t.topic == _topic)
        .length;
    final known = terms
        .where(
          (t) =>
              (_topic == null || t.topic == _topic) && _known.contains(t.word),
        )
        .length;
    final done = _index >= _deck.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Literature Flashcards'),
        actions: [
          IconButton(
            tooltip: 'Shuffle',
            icon: const Icon(Icons.shuffle),
            onPressed: () => setState(() => _buildDeck(shuffle: true)),
          ),
        ],
      ),
      body: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                for (final t in [null, ...topics])
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: ChoiceChip(
                      label: Text(t ?? 'All'),
                      selected: _topic == t,
                      onSelected: (_) => setState(() {
                        _topic = t;
                        _buildDeck();
                      }),
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: LinearProgressIndicator(
              value: total == 0 ? 0 : known / total,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Text('$known of $total known'),
          ),
          Expanded(
            child: done
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          known == total
                              ? 'You know them all!'
                              : 'Round finished',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 16),
                        FilledButton(
                          onPressed: () => setState(() {
                            if (known == total) _known.clear();
                            _buildDeck(shuffle: true);
                          }),
                          child: Text(
                            known == total ? 'Start again' : 'Review the rest',
                          ),
                        ),
                      ],
                    ),
                  )
                : _Card(
                    term: _deck[_index],
                    flipped: _flipped,
                    onTap: () => setState(() => _flipped = !_flipped),
                  ),
          ),
          if (!done && _flipped)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => _answer(false),
                      child: const Text('Still learning'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton(
                      onPressed: () => _answer(true),
                      child: const Text('I knew it'),
                    ),
                  ),
                ],
              ),
            )
          else
            const SizedBox(height: 80),
        ],
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.term, required this.flipped, required this.onTap});

  final Term term;
  final bool flipped;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.all(16),
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: Card(
            key: ValueKey(flipped),
            elevation: 3,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: flipped
                    ? Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            term.meaning,
                            style: text.titleLarge,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Example: ${term.example}',
                            style: text.bodyLarge?.copyWith(
                              fontStyle: FontStyle.italic,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      )
                    : Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            term.word,
                            style: text.displaySmall,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            '${term.topic} · tap to see the meaning',
                            style: text.bodyMedium,
                          ),
                        ],
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
