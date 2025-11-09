// lib/main.dart
import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const FlashcardQuizApp());
}

class FlashcardQuizApp extends StatelessWidget {
  const FlashcardQuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flashcard Quiz',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: const FlashcardHomePage(),
    );
  }
}

class Flashcard {
  final int id;
  final String question;
  final String answer;

  Flashcard({required this.id, required this.question, required this.answer});
}

class FlashcardHomePage extends StatefulWidget {
  const FlashcardHomePage({super.key});

  @override
  State<FlashcardHomePage> createState() => _FlashcardHomePageState();
}

class _FlashcardHomePageState extends State<FlashcardHomePage> {
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();
  final List<Flashcard> _cards = [];
  final Set<int> _expandedCards = {};
  int _learnedCount = 0;

  @override
  void initState() {
    super.initState();
    _loadInitialCards();
  }

  /// Load first set of quiz flashcards
  void _loadInitialCards() {
    final initialCards = List.generate(
      6,
          (i) => Flashcard(
        id: i,
        question: 'Question ${i + 1}: What is ${i + 2} + ${i + 3}?',
        answer: 'Answer: ${i + 2 + i + 3}',
      ),
    );

    _cards.addAll(initialCards);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      for (var i = 0; i < _cards.length; i++) {
        _listKey.currentState?.insertItem(i);
      }
    });
  }

  /// Pull-to-refresh to get a new set of random questions
  Future<void> _refreshList() async {
    await Future.delayed(const Duration(milliseconds: 400));
    final random = Random();
    final newCards = List.generate(
      6,
          (i) => Flashcard(
        id: random.nextInt(99999),
        question: 'New Question ${random.nextInt(100)}',
        answer: 'Answer: ${random.nextInt(100) + 1}',
      ),
    );

    // Remove existing cards with animation
    for (int i = _cards.length - 1; i >= 0; i--) {
      final removedCard = _cards.removeAt(i);
      _listKey.currentState?.removeItem(
        i,
            (context, animation) => _buildItem(removedCard, i, animation),
        duration: const Duration(milliseconds: 200),
      );
    }

    // Reset stats
    _learnedCount = 0;
    _expandedCards.clear();

    // Insert new cards
    for (int i = 0; i < newCards.length; i++) {
      _cards.insert(i, newCards[i]);
      _listKey.currentState?.insertItem(i);
      await Future.delayed(const Duration(milliseconds: 60));
    }

    setState(() {});
  }

  /// Add a new question dynamically
  void _addNewCard() {
    final random = Random();
    final newCard = Flashcard(
      id: random.nextInt(99999),
      question: 'Added Question ${random.nextInt(100)}',
      answer: 'Added Answer ${random.nextInt(100)}',
    );

    _cards.insert(0, newCard);
    _listKey.currentState?.insertItem(0, duration: const Duration(milliseconds: 300));
    setState(() {});
  }

  /// When a card is dismissed (learned)
  void _markAsLearned() {
    setState(() {
      _learnedCount++;
    });
  }

  /// Build each flashcard widget
  Widget _buildItem(Flashcard card, int index, Animation<double> animation) {
    return SizeTransition(
      sizeFactor: animation,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: Dismissible(
          key: ValueKey(card.id),
          direction: DismissDirection.endToStart,
          background: Container(
            alignment: Alignment.centerRight,
            color: Colors.green,
            padding: const EdgeInsets.only(right: 20),
            child: const Icon(Icons.check, color: Colors.white, size: 30),
          ),
          onDismissed: (_) {
            final removedCard = _cards.removeAt(index);
            _markAsLearned();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Learned: ${removedCard.question}')),
            );
            _listKey.currentState?.removeItem(
              index,
                  (context, animation) => _buildItem(removedCard, index, animation),
            );
          },
          child: Card(
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () {
                setState(() {
                  if (_expandedCards.contains(card.id)) {
                    _expandedCards.remove(card.id);
                  } else {
                    _expandedCards.add(card.id);
                  }
                });
              },
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      card.question,
                      style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 8),
                    AnimatedCrossFade(
                      firstChild: const SizedBox.shrink(),
                      secondChild: Text(
                        card.answer,
                        style: const TextStyle(fontSize: 15, color: Colors.black87),
                      ),
                      crossFadeState: _expandedCards.contains(card.id)
                          ? CrossFadeState.showSecond
                          : CrossFadeState.showFirst,
                      duration: const Duration(milliseconds: 250),
                    ),
                    const SizedBox(height: 8),
                    const Align(
                      alignment: Alignment.bottomRight,
                      child: Text(
                        "Swipe left to mark as learned",
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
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

  @override
  Widget build(BuildContext context) {
    final total = _cards.length + _learnedCount;
    final progress = total == 0 ? 0.0 : _learnedCount / total;

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: _addNewCard,
        child: const Icon(Icons.add),
      ),
      body: NestedScrollView(
        headerSliverBuilder: (context, _) {
          return [
            SliverAppBar(
              pinned: true,
              expandedHeight: 140,
              flexibleSpace: FlexibleSpaceBar(
                title: Text('Progress: $_learnedCount / $total learned'),
                background: Container(
                  padding: const EdgeInsets.all(16),
                  alignment: Alignment.bottomLeft,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Flashcards Quiz App',
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 6),
                      LinearProgressIndicator(
                        value: progress,
                        minHeight: 6,
                        backgroundColor: Colors.white.withOpacity(0.5),
                        color: Colors.deepPurpleAccent,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ];
        },
        body: RefreshIndicator(
          onRefresh: _refreshList,
          child: AnimatedList(
            key: _listKey,
            initialItemCount: _cards.length,
            itemBuilder: (context, index, animation) {
              if (index >= _cards.length) return const SizedBox.shrink();
              return _buildItem(_cards[index], index, animation);
            },
          ),
        ),
      ),
    );
  }
}
