import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// MODEL
class Song {
  final String title;
  final String artist;
  final int rank;
  final String image;

  Song({
    required this.title,
    required this.artist,
    required this.rank,
    required this.image,
  });
}

final List<Song> songs = [
  Song(
    title: "Supernova",
    artist: "aespa",
    rank: 1,
    image: "assets/images/supernova.jpg",
  ),
  Song(
    title: "Magnetic",
    artist: "ILLIT",
    rank: 2,
    image: "assets/images/magnetic.jpg",
  ),
  Song(
    title: "How Sweet",
    artist: "NewJeans",
    rank: 3,
    image: "assets/images/how_sweet.jpg",
  ),
  Song(
    title: "Sheesh",
    artist: "BABYMONSTER",
    rank: 4,
    image: "assets/images/sheesh.jpg",
  ),
  Song(
    title: "Drama",
    artist: "aespa",
    rank: 5,
    image: "assets/images/drama.jpg",
  ),
  Song(
    title: "Super Shy",
    artist: "NewJeans",
    rank: 6,
    image: "assets/images/super shy.jpg",
  ),
];

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isDark = true;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: isDark ? ThemeData.dark() : ThemeData.light(),
      home: MainPage(
        isDark: isDark,
        onToggleTheme: () {
          setState(() {
            isDark = !isDark;
          });
        },
      ),
    );
  }
}

// MAIN PAGE
class MainPage extends StatefulWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;

  const MainPage({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
  });

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int tabIndex = 0;
  List<Song> favorites = [];

  void toggleFav(Song song) {
    setState(() {
      favorites.contains(song) ? favorites.remove(song) : favorites.add(song);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("KPOP Weekly"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(widget.isDark ? Icons.dark_mode : Icons.light_mode),
            onPressed: widget.onToggleTheme,
          ),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: tabIndex,
        selectedItemColor: Colors.pinkAccent,
        onTap: (i) => setState(() => tabIndex = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: "Chart"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Like"),
        ],
      ),

      body: tabIndex == 0 ? chartPage() : favoritePage(),
    );
  }

  // CHART PAGE
  Widget chartPage() {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: songs.length,
      itemBuilder: (context, i) {
        final song = songs[i];
        final isFav = favorites.contains(song);

        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.grey.shade900,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              Text(
                "${song.rank}",
                style: const TextStyle(fontSize: 20, color: Colors.pinkAccent),
              ),

              const SizedBox(width: 10),

              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  song.image,
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      song.title,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      song.artist,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),

              IconButton(
                onPressed: () => toggleFav(song),
                icon: Icon(
                  isFav ? Icons.favorite : Icons.favorite_border,
                  color: Colors.pinkAccent,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // FAVORITE PAGE
  Widget favoritePage() {
    if (favorites.isEmpty) {
      return const Center(child: Text("No Favorites Yet"));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: favorites.length,
      itemBuilder: (context, i) {
        final song = favorites[i];

        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.grey.shade900,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  song.image,
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(child: Text(song.title)),
              const Icon(Icons.favorite, color: Colors.pinkAccent),
            ],
          ),
        );
      },
    );
  }
}
