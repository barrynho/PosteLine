import 'package:conours/register_page.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  // Liste des pages pour chaque onglet
  static const List<Widget> _pages = <Widget>[
    HomeContent(),       // Accueil
    Center(child: Text('Catégories', style: TextStyle(color: Colors.white))), // Catégories
    Center(child: Text('Favoris', style: TextStyle(color: Colors.white))),   // Favoris
    Center(child: Text('Paramètres', style: TextStyle(color: Colors.white))), // Paramètres
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      drawer: const AppDrawer(),
      body: SafeArea(
        child: Column(
          children: [
            const HomeHeader(),
            if (_selectedIndex == 0) const HomeCategories(),
            Expanded(child: _pages[_selectedIndex]),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.blue,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Accueil',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: 'Catégories',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favoris',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Paramètres',
          ),
        ],
      ),
    );
  }
}

// =====================
// 🔝 HEADER
// =====================
class HomeHeader extends StatefulWidget {
  const HomeHeader({super.key});

  @override
  State<HomeHeader> createState() => _HomeHeaderState();
}

class _HomeHeaderState extends State<HomeHeader> {
  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      color: Colors.blue,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          // ☰ MENU
          Builder(
            builder: (context) => GestureDetector(
              onTap: () => Scaffold.of(context).openDrawer(),
              child: const Icon(Icons.menu, color: Colors.white, size: 28),
            ),
          ),
          const SizedBox(width: 12),
          // 🔍 TITRE ↔ BARRE DE RECHERCHE
          Expanded(
            child: _isSearching
                ? TextField(
                    controller: _searchController,
                    autofocus: true,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      hintText: 'Rechercher un concours...',
                      hintStyle: TextStyle(color: Colors.white70),
                      border: InputBorder.none,
                    ),
                    onChanged: (value) {
                      debugPrint('Recherche : $value');
                    },
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Poste',
                        style: TextStyle(
                          color: Colors.black54,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text(
                          'Line',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
          ),
          // 🔄 ICONES DROITE
          IconButton(
            icon: Icon(
              _isSearching ? Icons.close : Icons.search,
              color: Colors.white,
              size: 26,
            ),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => RegisterPage()
                  )
              );
              setState(() {
                if (_isSearching) _searchController.clear();
                _isSearching = !_isSearching;
              });
            },
          ),
          const SizedBox(width: 6),
          const Icon(Icons.person_outline, color: Colors.white, size: 26),
        ],
      ),
    );
  }
}

// =====================
// 🏷 CATEGORIES STYLE TAGS
// =====================
class HomeCategories extends StatelessWidget {
  const HomeCategories({super.key});

  final List<String> categories = const [
    'Écoles',
    'Universités',
    'Instituts',
    'Administrations',
    'Favoris',
    'Stages',
    'Concours publics',
    'Concours privés',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.blue,
      height: 50,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final category = categories[index];
          return GestureDetector(
            onTap: () => debugPrint('Catégorie sélectionnée: $category'),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Text(
                category,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// =====================
// 📄 PAGE CONTENT
// =====================
// =====================
// 📄 PAGE CONTENT
// =====================
class HomeContent extends StatefulWidget {
  const HomeContent({super.key});

  @override
  State<HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<HomeContent> {
  // Stats par post
  final List<int> likes = [38, 25, 10, 42, 18];
  final List<int> dislikes = [2, 1, 0, 3, 1];
  final List<int> comments = [10, 5, 2, 8, 1];
  final List<int> views = [120, 80, 45, 200, 60];

  // Contrôleurs pour les commentaires
  final List<TextEditingController> commentControllers =
      List.generate(5, (_) => TextEditingController());
  final List<bool> showCommentBox = List.generate(5, (_) => false);

  void _showLoginRequiredDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        title: const Text(
          'Connexion requise',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: const Text(
          'Vous devez être connecté pour postuler à ce concours.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
            onPressed: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const RegisterPage()),
              );
            },
            child: const Text('Se connecter'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        itemCount: 5,
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.only(bottom: 18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 10,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 👤 HEADER POST
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: const [
                      CircleAvatar(
                        radius: 24,
                        backgroundImage: AssetImage('assets/images/logo.png'),
                      ),
                      SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "AltEmploi Gabon",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 15,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            "Recrutement · Libreville",
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                      Spacer(),
                      Icon(Icons.more_horiz, color: Colors.grey),
                    ],
                  ),
                ),
                // 📝 DESCRIPTION
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 14),
                  child: Text(
                    "Nous recrutons un Assistant de gestion (H/F) pour un client du secteur agro-industriel. Profil motivé, organisé et rigoureux.",
                    style: TextStyle(
                      fontSize: 14.5,
                      height: 1.4,
                      color: Colors.black87,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                // 🖼 IMAGE POST
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Image.asset(
                      'assets/images/concours1.jpg',
                      height: 210,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                // ❤️💔 STATS ET VUES
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Row(
                    children: [
                      Icon(Icons.favorite, color: Colors.red, size: 18),
                      const SizedBox(width: 4),
                      Text("${likes[index]}", style: const TextStyle(fontSize: 13)),
                      const SizedBox(width: 12),
                      Icon(Icons.thumb_down_alt, color: Colors.grey, size: 18),
                      const SizedBox(width: 4),
                      Text("${dislikes[index]}", style: const TextStyle(fontSize: 13)),
                      const SizedBox(width: 12),
                      Icon(Icons.chat_bubble_outline, size: 16, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text("${comments[index]} commentaires", style: const TextStyle(fontSize: 13)),
                      const Spacer(),
                      Icon(Icons.remove_red_eye, color: Colors.grey, size: 16),
                      const SizedBox(width: 4),
                      Text("${views[index]}", style: const TextStyle(fontSize: 13)),
                    ],
                  ),
                ),
                const Divider(height: 20),
                // 👍👎 COMMENTAIRE PARTAGE (corrigé espacement)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      // 👍 J'aime
                      Row(
                        children: [
                          IconButton(
                            icon: Icon(Icons.thumb_up_alt_outlined, size: 20, color: Colors.grey[700]),
                            onPressed: () {
                              setState(() {
                                likes[index]++;
                              });
                            },
                          ),
                          Text("${likes[index]}", style: TextStyle(color: Colors.grey[700])),
                        ],
                      ),
                      // 👎 Je n'aime pas
                      Row(
                        children: [
                          IconButton(
                            icon: Icon(Icons.thumb_down_alt_outlined, size: 20, color: Colors.grey[700]),
                            onPressed: () {
                              setState(() {
                                dislikes[index]++;
                              });
                            },
                          ),
                          Text("${dislikes[index]}", style: TextStyle(color: Colors.grey[700])),
                        ],
                      ),
                      // 💬 Commenter
                      IconButton(
                        icon: Icon(Icons.comment_outlined, size: 20, color: Colors.grey[700]),
                        onPressed: () {
                          setState(() {
                            showCommentBox[index] = !showCommentBox[index];
                          });
                        },
                      ),
                      // 🔗 Partager
                      IconButton(
                        icon: Icon(Icons.share_outlined, size: 20, color: Colors.grey[700]),
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
                // 📝 BOX POUR COMMENTAIRE
                if (showCommentBox[index])
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: commentControllers[index],
                            decoration: const InputDecoration(
                              hintText: "Écrire un commentaire...",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.all(Radius.circular(12)),
                                borderSide: BorderSide(color: Colors.grey),
                              ),
                              contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              if(commentControllers[index].text.isNotEmpty){
                                comments[index]++;
                                commentControllers[index].clear();
                                showCommentBox[index] = false;
                              }
                            });
                          },
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                          child: const Text("Envoyer"),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 6),
                // 🎯 POSTULER
                Padding(
                  padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                  child: SizedBox(
                    width: double.infinity,
                    height: 44,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(22),
                        ),
                        elevation: 1,
                      ),
                      onPressed: () => _showLoginRequiredDialog(context),
                      child: const Text(
                        "Postuler maintenant",
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}


// =====================
// 📂 DRAWER
// =====================
class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: ListView(
        children: const [
          DrawerHeader(
            child: Center(
              child: Text(
                'MENU',
                style: TextStyle(
                  color: Colors.blue,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          DrawerItem(title: 'Accueil', icon: Icons.home),
          DrawerItem(title: 'Catégories', icon: Icons.category),
          DrawerItem(title: 'Favoris', icon: Icons.favorite),
          DrawerItem(title: 'Paramètres', icon: Icons.settings),
        ],
      ),
    );
  }
}

// =====================
// 📌 DRAWER ITEM
// =====================
class DrawerItem extends StatelessWidget {
  final String title;
  final IconData icon;

  const DrawerItem({super.key, required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Colors.blue),
      title: Text(title, style: const TextStyle(color: Colors.black54)),
      onTap: () => Navigator.pop(context),
    );
  }
}
