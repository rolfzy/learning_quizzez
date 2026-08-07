import 'package:flutter/material.dart';
import 'Data/Data.dart';
import 'Data/ScoreData.dart';

class Scoreboardpage extends StatefulWidget {
  const Scoreboardpage({super.key});

  @override
  State<Scoreboardpage> createState() => _ScoreboardpageState();
}

class _ScoreboardpageState extends State<Scoreboardpage> {

  Map<String, dynamic> _getRankStyle(int rank) {
    switch (rank){
      case 1:
        return {
        'cardBgColor' : const Color(0xFFFFF9E6),
        'borderColor' : const Color(0xFFFFD700),
        'rankWidget' : const Icon(Icons.emoji_events, color: Color(0xFFFFC107), size: 26),
    };
        case 2:
          return{
    'cardBgColor' : const Color(0xFFF4F5F7),
    'borderColor' : const Color(0xFFC0C0C0),
    'rankWidget' :  const Icon(Icons.emoji_events, color: Color(0xFFA0A0A0), size: 25),
  };
        case 3:
          return{
    'cardBgColor' : const Color(0xFFFFF3E0),
    'borderColor' : const Color(0xFFCD7F32),
    'rankWidget' :  const Icon(Icons.emoji_events, color: Color(0xFFCD7F32), size: 24),
    };
          default:
            return {
              'cardBgColor' : Colors.white,
              'borderColor' : Colors.grey.shade200,
              'rankWidget' : SizedBox(
                width: 26,
                child: Text(
                  '$rank',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey.shade600,
                  ),
                ),
              ),
            };


  }
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FE),
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'ScoreBoard 🏆',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87),
        ),
      ),
      body: SafeArea(
        child: ListView.separated(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          itemCount: ScoreboardData.length,
          separatorBuilder: (context, index) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            final item = ScoreboardData[index];
            final int rank = index + 1;
            final style = _getRankStyle(rank);

            return Card(
              elevation: rank <= 3 ? 2 : 0.5,
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(
                  color: style['borderColor'] as Color,
                  width: rank <= 3 ? 1.5 : 1,
                ),
              ),
              child: Container(
                color: style['cardBgColor'] as Color,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  children: [

                    style['rankWidget'] as Widget,
                    const SizedBox(width: 12),

                    // 2. Foto Profil
                    CircleAvatar(
                      radius: 22,
                      backgroundColor: Colors.grey.shade200,
                      backgroundImage: NetworkImage(item['imgprofile'] ?? ''),
                    ),
                    const SizedBox(width: 12),

                    // 3. Nama Pengguna
                    Expanded(
                      child: Text(
                        item['name'] ?? '',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: rank <= 3 ? FontWeight.bold : FontWeight.w600,
                          color: Colors.black87,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),

                    const SizedBox(width: 8),

                    // 4. Skor + Label Unit 'pts' 🏷️
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          item['score'] ?? '0',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: rank == 1 ? const Color(0xFFD97706) : const Color(0xFF00A8E8),
                          ),
                        ),
                        Text(
                          'pts', // 👈 Label unit points
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey.shade500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}