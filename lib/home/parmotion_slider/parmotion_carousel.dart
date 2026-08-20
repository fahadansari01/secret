import 'dart:async';

import 'package:flutter/material.dart';

import '../home_screen.dart';




class Parmotioncarousel extends StatefulWidget{
  const Parmotioncarousel({super.key});

  @override
  State<Parmotioncarousel> createState() => _ParmotioncarouselState();
}

class _ParmotioncarouselState extends State<Parmotioncarousel> {

  final List<PromotionAd> promotionAds = [
    PromotionAd(
      title: '🚀 Premium CV Builder',
      subtitle: 'Create professional CVs with ATS optimization',
      imageUrl: 'https://picsum.photos/400/200?random=100',
      backgroundColor: const Color(0xFF077D38),
      buttonText: 'Try Now',
    ),
    PromotionAd(
      title: '🔍 Visa Check Pro',
      subtitle: 'Real-time visa status verification for all Gulf countries',
      imageUrl: 'https://picsum.photos/400/200?random=101',
      backgroundColor: const Color(0xFF2196F3),
      buttonText: 'Check Now',
    ),
    PromotionAd(
      title: '💼 Top Jobs',
      subtitle: '500+ new positions added this week',
      imageUrl: 'https://picsum.photos/400/200?random=102',
      backgroundColor: const Color(0xFF9C27B0),
      buttonText: 'View Jobs',
    ),
  ];

  late PageController _adPageController;
  int _currentAdIndex = 0;
  Timer? _adTimer;

  @override
  void initState() {
    super.initState();
    _adPageController = PageController(initialPage: 0);
    _startAutoPlay();
  }

  @override
  void dispose() {
    _adTimer?.cancel();
    _adPageController.dispose();
    super.dispose();
  }

  void _startAutoPlay() {
    _adTimer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (_adPageController.hasClients) {
        int nextPage = _currentAdIndex + 1;
        if (nextPage >= promotionAds.length) {
          nextPage = 0;
        }
        _adPageController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return  Container(
      height: 160,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          PageView.builder(
            controller: _adPageController,
            onPageChanged: (index) {
              setState(() {
                _currentAdIndex = index;
              });
            },
            itemCount: promotionAds.length,
            itemBuilder: (context, index) {
              final ad = promotionAds[index];
              return Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      ad.backgroundColor,
                      ad.backgroundColor.withValues(alpha: 0.7),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            ad.title,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            ad.subtitle,
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.white.withValues(alpha: 0.9),
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              ad.buttonText,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: ad.backgroundColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          ad.imageUrl,
                          height: 100,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => Container(
                            height: 100,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.image,
                              color: Colors.white,
                              size: 40,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          // Dot Indicators
          Positioned(
            bottom: 8,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                promotionAds.length,
                    (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: _currentAdIndex == index ? 24 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: _currentAdIndex == index
                        ? Colors.white
                        : Colors.white.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}