import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Локальні манги
  final List<Map<String, String>> mangaList = const [
    {
      "title": "Solo Leveling",
      "chapter": "Ch. 200",
      "image": "solo.jpg"
    },
    {
      "title": "One Piece",
      "chapter": "Ch. 1110",
      "image": "onepiece.jpg"
    },
    {
      "title": "Jujutsu Kaisen",
      "chapter": "Ch. 253",
      "image": "jjk.jpg"
    },
    {
      "title": "Omniscient Reader",
      "chapter": "Ch. 180",
      "image": "reader.jpg"
    },
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    int crossAxisCount = width > 600 ? 4 : 2; // Більше колонок на великих екранах

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Manga List"),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () => Navigator.pushNamed(context, '/profile'),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(6),
        child: GridView.builder(
          itemCount: mangaList.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: 0.48, // Картки стали вдвічі компактніші
          ),
          itemBuilder: (context, index) {
            final manga = mangaList[index];

            return InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () {},
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Зменшене зображення
                    ClipRRect(
                      borderRadius:
                          const BorderRadius.vertical(top: Radius.circular(14)),
                      child: Image.asset(
                        "lib/assets/manga/${manga['image']!}",
                        height: 120, // Було 160 → зменшено
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),

                    // Менші текстові блоки
                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            manga["title"]!,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            manga["chapter"]!,
                            style: TextStyle(
                              color: Colors.grey.shade700,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    )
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
