// import 'package:empowered_ai/src/data/models/exam_result_model.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';

// class ExamResultScreen extends StatelessWidget {
//   final ExamResultModel result;

//   const ExamResultScreen({super.key, required this.result});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xfff4f5f7),
//       body: Center(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(24),
//           child: ConstrainedBox(
//             constraints: const BoxConstraints(maxWidth: 1100),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 _topCard(),
//                 const SizedBox(height: 18),

//                 /// ROW 1
//                 Row(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Expanded(
//                       flex: 2,
//                       child: Column(
//                         crossAxisAlignment:
//                             CrossAxisAlignment.stretch, // FIXED ALIGNMENT
//                         children: [
//                           _rankCard(),
//                           const SizedBox(height: 12),
//                           _mentorCard(),
//                         ],
//                       ),
//                     ),

//                     const SizedBox(width: 16),

//                     Expanded(flex: 3, child: _weakAreaCard()),
//                   ],
//                 ),

//                 const SizedBox(height: 22),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _topCard() {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(26),
//       decoration: BoxDecoration(
//         color: const Color(0xFF010029),
//         borderRadius: BorderRadius.circular(18),
//       ),
//       child: Row(
//         children: [
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const Text(
//                   "Final Result",
//                   style: TextStyle(color: Colors.white70, fontSize: 13),
//                 ),
//                 const SizedBox(height: 10),
//                 Row(
//                   children: [
//                     Text(
//                       "${result.score}",
//                       style: const TextStyle(
//                         fontSize: 52,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.white,
//                       ),
//                     ),
//                     Text(
//                       "/${result.total}",
//                       style: const TextStyle(
//                         fontSize: 24,
//                         color: Colors.white70,
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 6),
//                 const Text(
//                   "Keep pushing! You can improve 🚀",
//                   style: TextStyle(color: Colors.white),
//                 ),
//                 const SizedBox(height: 18),
//                 Row(
//                   children: [
//                     _miniStat("Attempted", "${result.total}/${result.total}"),
//                     const SizedBox(width: 14),
//                     _miniStat("Correct", "${result.score}"),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(width: 24),
//           SizedBox(
//             width: 150,
//             height: 150,
//             child: Stack(
//               alignment: Alignment.center,
//               children: [
//                 SizedBox(
//                   width: 130,
//                   height: 130,
//                   child: CircularProgressIndicator(
//                     strokeWidth: 10,
//                     value: result.accuracy / 100,
//                     backgroundColor: Colors.white24,
//                     valueColor: const AlwaysStoppedAnimation<Color>(
//                       Colors.white,
//                     ),
//                   ),
//                 ),
//                 Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     Text(
//                       "${result.accuracy}%",
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontSize: 30,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     const Text(
//                       "ACCURACY",
//                       style: TextStyle(color: Colors.white70, fontSize: 11),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _miniStat(String title, String value) {
//     return Container(
//       width: 130,
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(.10),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             title,
//             style: const TextStyle(color: Colors.white70, fontSize: 12),
//           ),
//           const SizedBox(height: 6),
//           Text(
//             value,
//             style: const TextStyle(
//               color: Colors.white,
//               fontWeight: FontWeight.bold,
//               fontSize: 24,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _rankCard() {
//     return _whiteCard(
//       child: Column(
//         children: [
//           const CircleAvatar(
//             radius: 28,
//             backgroundColor: Color(0xffFDE7D7),
//             child: Icon(
//               Icons.emoji_events_outlined,
//               color: Colors.orange,
//               size: 30,
//             ),
//           ),
//           const SizedBox(height: 18),
//           Text(
//             "AIR #${result.rank}",
//             style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 28),
//           ),
//           const SizedBox(height: 12),
//           Text(
//             "You performed better than ${result.percentile}% students this week.",
//             textAlign: TextAlign.center,
//             style: TextStyle(color: Colors.grey.shade700, height: 1.5),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _mentorCard() {
//     return _whiteCard(
//       color: const Color(0xffEEF2FF),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               SizedBox(
//                 height: 48,
//                 width: 48,
//                 child: Image.asset("assets/images/aimentor.png"),
//               ),
//               const SizedBox(width: 10),
//               const Expanded(
//                 child: Text(
//                   "AI Mentor Insight",
//                   style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 18),

//           ...result.mentorAdvice.map(
//             (advice) => Padding(
//               padding: const EdgeInsets.only(bottom: 14),
//               child: Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Padding(
//                     padding: EdgeInsets.only(top: 7),
//                     child: CircleAvatar(
//                       radius: 3,
//                       backgroundColor: Color(0xff0D4CC9),
//                     ),
//                   ),
//                   const SizedBox(width: 10),
//                   Expanded(
//                     child: Text(
//                       advice,
//                       style: TextStyle(
//                         color: Colors.grey.shade800,
//                         height: 1.6,
//                         fontSize: 15,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _weakAreaCard() {
//     return _whiteCard(
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             "Weak Areas",
//             style: GoogleFonts.inter(
//               fontWeight: FontWeight.w500,
//               fontSize: 18,
//               color: const Color(0xFF010029),
//             ),
//           ),
//           const SizedBox(height: 18),

//           ...result.weakAreas.map(
//             (e) => Container(
//               margin: const EdgeInsets.only(bottom: 12),
//               padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
//               decoration: BoxDecoration(
//                 color: const Color(0xffFFF4F4),
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: Row(
//                 children: [
//                   const CircleAvatar(radius: 4, backgroundColor: Colors.red),
//                   const SizedBox(width: 10),
//                   Expanded(child: Text(e)),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _whiteCard({required Widget child, Color color = Colors.white}) {
//     return Container(
//       width: double.infinity, // IMPORTANT FIX
//       padding: const EdgeInsets.all(22),
//       decoration: BoxDecoration(
//         color: color,
//         borderRadius: BorderRadius.circular(18),
//       ),
//       child: child,
//     );
//   }
// }

import 'package:empowered_ai/src/data/models/exam_result_model.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ExamResultScreen extends StatelessWidget {
  final ExamResultModel result;

  const ExamResultScreen({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 700;
    final isTablet = size.width >= 700 && size.width < 1050;

    return Scaffold(
      backgroundColor: const Color(0xfff4f5f7),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 14 : 24,
              vertical: isMobile ? 14 : 24,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1150),
              child: Column(
                children: [
                  _topCard(isMobile),

                  const SizedBox(height: 18),

                  /// RESPONSIVE BODY
                  if (isMobile)
                    Column(
                      children: [
                        _rankCard(),
                        const SizedBox(height: 14),
                        _mentorCard(),
                        const SizedBox(height: 14),
                        _weakAreaCard(),
                      ],
                    )
                  else if (isTablet)
                    Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: _rankCard()),
                            const SizedBox(width: 16),
                            Expanded(child: _weakAreaCard()),
                          ],
                        ),
                        const SizedBox(height: 16),
                        _mentorCard(),
                      ],
                    )
                  else
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 2,
                          child: Column(
                            children: [
                              _rankCard(),
                              const SizedBox(height: 14),
                              _mentorCard(),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(flex: 3, child: _weakAreaCard()),
                      ],
                    ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// ---------------- TOP CARD ----------------
  Widget _topCard(bool isMobile) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isMobile ? 18 : 26),
      decoration: BoxDecoration(
        color: const Color(0xFF010029),
        borderRadius: BorderRadius.circular(18),
      ),
      child: isMobile
          ? Column(
              children: [
                _topLeft(isMobile),
                const SizedBox(height: 22),
                _accuracyCircle(isMobile),
              ],
            )
          : Row(
              children: [
                Expanded(child: _topLeft(isMobile)),
                const SizedBox(width: 30),
                _accuracyCircle(isMobile),
              ],
            ),
    );
  }

  Widget _topLeft(bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Final Result",
          style: TextStyle(color: Colors.white70, fontSize: 13),
        ),
        const SizedBox(height: 10),

        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              "${result.score}",
              style: TextStyle(
                fontSize: isMobile ? 42 : 56,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(
                "/${result.total}",
                style: TextStyle(
                  fontSize: isMobile ? 22 : 26,
                  color: Colors.white70,
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 8),

        const Text(
          "Keep pushing! You can improve 🚀",
          style: TextStyle(color: Colors.white),
        ),

        const SizedBox(height: 18),

        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _miniStat("Attempted", "${result.total}/${result.total}"),
            _miniStat("Correct", "${result.score}"),
          ],
        ),
      ],
    );
  }

  Widget _accuracyCircle(bool isMobile) {
    final boxSize = isMobile ? 125.0 : 150.0;
    final progressSize = isMobile ? 105.0 : 130.0;

    return SizedBox(
      width: boxSize,
      height: boxSize,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: progressSize,
            height: progressSize,
            child: CircularProgressIndicator(
              strokeWidth: 10,
              value: result.accuracy / 100,
              backgroundColor: Colors.white24,
              valueColor: const AlwaysStoppedAnimation(Colors.white),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "${result.accuracy}%",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: isMobile ? 24 : 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Text(
                "ACCURACY",
                style: TextStyle(color: Colors.white70, fontSize: 11),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _miniStat(String title, String value) {
    return Container(
      width: 135,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.10),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(color: Colors.white70, fontSize: 12),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  /// ---------------- RANK CARD ----------------
  Widget _rankCard() {
    return _whiteCard(
      child: Column(
        children: [
          const CircleAvatar(
            radius: 28,
            backgroundColor: Color(0xffFDE7D7),
            child: Icon(
              Icons.emoji_events_outlined,
              color: Colors.orange,
              size: 30,
            ),
          ),
          const SizedBox(height: 18),
          Text(
            "AIR #${result.rank}",
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 28),
          ),
          const SizedBox(height: 12),
          Text(
            "You performed better than ${result.percentile}% students this week.",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey.shade700, height: 1.5),
          ),
        ],
      ),
    );
  }

  /// ---------------- MENTOR CARD ----------------
  Widget _mentorCard() {
    return _whiteCard(
      color: const Color(0xffEEF2FF),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SizedBox(
                height: 48,
                width: 48,
                child: Image.asset("assets/images/aimentor.png"),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Text(
                  "AI Mentor Insight",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),

          ...result.mentorAdvice.map(
            (advice) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 7),
                    child: CircleAvatar(
                      radius: 3,
                      backgroundColor: Color(0xff0D4CC9),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      advice,
                      style: TextStyle(
                        color: Colors.grey.shade800,
                        height: 1.6,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// ---------------- WEAK AREA ----------------
  Widget _weakAreaCard() {
    return _whiteCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Weak Areas",
            style: GoogleFonts.inter(
              fontWeight: FontWeight.w600,
              fontSize: 18,
              color: const Color(0xFF010029),
            ),
          ),
          const SizedBox(height: 18),

          ...result.weakAreas.map(
            (e) => Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xffFFF4F4),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const CircleAvatar(radius: 4, backgroundColor: Colors.red),
                  const SizedBox(width: 10),
                  Expanded(child: Text(e)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// ---------------- COMMON CARD ----------------
  Widget _whiteCard({required Widget child, Color color = Colors.white}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(18),
      ),
      child: child,
    );
  }
}
