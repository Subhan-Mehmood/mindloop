import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/custom_app_bar.dart';
import 'package:mindloop_ai/constants/bottom_tip_banner.dart';
import '../constants/app_fonts.dart';
import '../constants/custom_button.dart';

class MatchingGameScreen extends StatefulWidget {
  const MatchingGameScreen({super.key});

  @override
  State<MatchingGameScreen> createState() => _MatchingGameState();
}

class _MatchingGameState extends State<MatchingGameScreen> {
  List<CardItem> cards = [];
  CardItem? firstSelectedCard;
  CardItem? secondSelectedCard;
  bool isChecking = false;
  int matchedPairs = 0;
  String message = "Start the game. Loopy is watching you!";
  bool showWrongMessage = false;

  final List<Color> cardColors = [
    AppColors.blueNormal,
    AppColors.violetNormal,
    AppColors.redNormal,
    AppColors.greenNormal,
    AppColors.yellowNormal,
    AppColors.greyNormal,
  ];

  @override
  void initState() {
    super.initState();
    _initializeGame();
  }

  void _initializeGame() {
    List<CardItem> newCards = [];
    for (int i = 0; i < cardColors.length; i++) {
      newCards.add(CardItem(id: i * 2, color: cardColors[i], isMatched: false));
      newCards.add(CardItem(id: i * 2 + 1, color: cardColors[i], isMatched: false));
    }

    newCards.shuffle();

    setState(() {
      cards = newCards;
      firstSelectedCard = null;
      secondSelectedCard = null;
      matchedPairs = 0;
      message = "Start the game. Loopy is watching you!";
      showWrongMessage = false;
    });
  }

  void _onCardTap(int index) {
    if (isChecking || cards[index].isMatched || cards[index].isFlipped) {
      return;
    }

    setState(() {
      cards[index] = cards[index].copyWith(isFlipped: true);

      if (firstSelectedCard == null) {
        firstSelectedCard = cards[index];
      } else {
        secondSelectedCard = cards[index];
        _checkForMatch();
      }
    });
  }

  void _checkForMatch() {
    setState(() {
      isChecking = true;
      showWrongMessage = false;
    });

    Future.delayed(const Duration(milliseconds: 1000), () {
      if (firstSelectedCard != null && secondSelectedCard != null) {
        if (firstSelectedCard!.color == secondSelectedCard!.color) {
          // Match found
          setState(() {
            for (int i = 0; i < cards.length; i++) {
              if (cards[i].color == firstSelectedCard!.color) {
                cards[i] = cards[i].copyWith(isMatched: true, isFlipped: true);
              }
            }
            matchedPairs++;
            message = "Great! Match found!";
          });

          if (matchedPairs == cardColors.length) {
            Future.delayed(const Duration(milliseconds: 500), () {
              setState(() {
                message = "Congratulations! You won the game!";
              });
            });
          }
        } else {
          setState(() {
            for (int i = 0; i < cards.length; i++) {
              if (cards[i].id == firstSelectedCard!.id || cards[i].id == secondSelectedCard!.id) {
                cards[i] = cards[i].copyWith(isFlipped: false);
              }
            }
            message = "Wrong answer! try again";
            showWrongMessage = true;
          });
        }
      }

      setState(() {
        firstSelectedCard = null;
        secondSelectedCard = null;
        isChecking = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.greyLight,
      appBar: const CustomAppBar(title: 'Matching Games'),
      body: Column(
        children: [
          SizedBox(height: 60,),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                children: [
                  const SizedBox(height: 16),
                  Expanded(
                    child: GridView.builder(
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 4, // Increased from 3 to 4 for smaller cards
                        crossAxisSpacing: 6,
                        mainAxisSpacing: 6,
                        childAspectRatio: 0.7, // Reduced from 0.8 to make cards smaller
                      ),
                      itemCount: cards.length,
                      itemBuilder: (context, index) {
                        return _buildCard(cards[index], index);
                      },
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.blueLightActive,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          child: Image.asset(
                            'assets/images/image 153.png',
                            fit: BoxFit.contain,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            message,
                            style: AppFonts.B1.copyWith(
                              color: AppColors.greyDarker,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: CustomButton(
                      text: 'Restart Game',
                      onPressed: _initializeGame,
                      style: ButtonStyle(
                        backgroundColor: AppColors.blueNormal,
                        hoverBackgroundColor: AppColors.blueNormal,
                        disabledBackgroundColor: AppColors.blueNormal,
                        borderColor: AppColors.blueNormalActive,
                        hoverBorderColor: AppColors.blueNormalActive,
                        disabledBorderColor: AppColors.blueNormalActive,
                        textColor: AppColors.greyDarker,
                        hoverTextColor: AppColors.greyDarker,
                        disabledTextColor: AppColors.greyDarker,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          BottomTipBanner(
            tipText: "Loopy's Hint: find pairs of each card to win the game!",
            iconAssetPath: 'assets/images/loopy_icon.png',
          ),
        ],
      ),
    );
  }

  Widget _buildCard(CardItem card, int index) {
    return GestureDetector(
      onTap: () => _onCardTap(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          color: card.isFlipped ? card.color : AppColors.greyNormal,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
            color: card.isMatched ? AppColors.greenNormal : AppColors.greyDark,
            width: card.isMatched ? 2 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 2,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: card.isFlipped || card.isMatched
            ? Icon(
          Icons.color_lens,
          color: Colors.white,
          size: 20,
        )
            : const Icon(
          Icons.question_mark,
          color: Colors.white,
          size: 20,
        ),
      ),
    );
  }
}

class CardItem {
  final int id;
  final Color color;
  final bool isFlipped;
  final bool isMatched;

  CardItem({
    required this.id,
    required this.color,
    this.isFlipped = false,
    this.isMatched = false,
  });

  CardItem copyWith({
    int? id,
    Color? color,
    bool? isFlipped,
    bool? isMatched,
  }) {
    return CardItem(
      id: id ?? this.id,
      color: color ?? this.color,
      isFlipped: isFlipped ?? this.isFlipped,
      isMatched: isMatched ?? this.isMatched,
    );
  }
}