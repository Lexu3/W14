import 'package:flutter/material.dart';
import 'package:flutter_project/widgets/job_tile.dart';
import 'package:flutter_project/models/job.dart';
import 'package:flutter_project/screens/job_detail_screen.dart';
import 'package:flutter_project/models/chat.dart';
import 'package:flutter_project/screens/teenscreen/chat_screenT.dart';
import 'package:flutter_project/screens/profile_screen.dart';
import 'package:flutter_project/screens/notifications_screen.dart';
import '../../models/user.dart';
import 'package:flutter_project/screens/bobrzhan.dart';
import 'package:flutter_project/screens/teenscreen/favorites_screen.dart';

class HomeScreenT extends StatefulWidget {
  final UserProfile? userProfile;

  const HomeScreenT({super.key, this.userProfile});

  @override
  State<HomeScreenT> createState() => _HomeScreenTState();
}

class _HomeScreenTState extends State<HomeScreenT> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late UserProfile _userProfile; 
  final List<Job> _allJobs = [
    const Job(
      title: 'Flutter Developer',
      company: 'Yandex',
      location: 'district: Bostandyk\ncity: Almaty',
      description: 'Test beautiful apps with Flutter.',
      experience: '1-3 Years Of Experience',
      field: 'Technology Field',
      isFavorite: false, 
    ),
    const Job(
      title: 'Shop Assistant',
      company: 'Qulpynai',
      location: 'city: Almaty',
      description: 'Help customers and organize products.',
      experience: 'Without Experience',
      field: 'Shop Assistant',
      isFavorite: false, 
    ),
    const Job(
      title: 'Delivery Driver',
      company: 'Wolt',
      location: 'city: Almaty',
      description: 'Deliver food orders to customers.',
      experience: 'No experience required',
      field: 'Delivery',
      isFavorite: false, 
    ),
  ];

  final List<Job> _favoriteJobs = [];

  final List<Chat> initialChats = [
    Chat(companyName: 'Bot-Bobrzhan', lastMessage: 'Hows your progress with the illust...', time: '10:30 AM'),
    Chat(companyName: 'Yandex', lastMessage: 'Start a chat', time: '11:00 AM'),
    Chat(companyName: 'Wolt', lastMessage: 'Good morning, I would like to do a par...', time: '11:30 AM'),
    Chat(companyName: 'Qulpynai', lastMessage: 'We need a sales assistant. Do you...', time: '11:30 AM'),
  ];

  List<Chat> _filteredChats = [];
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _filteredChats = List.from(initialChats);
    _searchController.addListener(_filterChats);
    _favoriteJobs.addAll(_allJobs.where((job) => job.isFavorite));
    _userProfile = widget.userProfile ??
        UserProfile(name: '', surname: '', city: '', hasWorkExperience: false, workExperienceDuration: '', aboutMe: '');
  }

  void _filterChats() {
    setState(() {
      _filteredChats = initialChats.where((chat) =>
          chat.companyName.toLowerCase().contains(_searchController.text.toLowerCase())).toList();
    });
  }

  Widget _getChatLeadingIcon(String companyName) {
    if (companyName == 'Bot-Bobrzhan') {
      return const CircleAvatar(
        backgroundImage: AssetImage('assets/bobrzhan_avatar.png'),
      );
    } else if (companyName == 'Yandex') {
      return const CircleAvatar(
        backgroundColor: Colors.red,
        child: Text('Я', style: TextStyle(color: Colors.white, fontSize: 20)),
      );
    } else if (companyName == 'Wolt') {
      return const CircleAvatar(
        backgroundColor: Colors.blue,
        child: Text('Wolt', style: TextStyle(color: Colors.white)),
      );
    } else if (companyName == 'Qulpynai') {
      return const CircleAvatar(
        backgroundColor: Colors.teal,
        child: Text('Q', style: TextStyle(color: Colors.white)),
      );
    }
    return CircleAvatar(child: Text(companyName[0].toUpperCase()));
  }

  void _updateFavoriteStatus(Job job) {
    setState(() {
      final index = _allJobs.indexOf(job);
      if (index != -1) {
        _allJobs[index] = _allJobs[index].copyWith(isFavorite: !job.isFavorite);
        if (_allJobs[index].isFavorite) {
          _favoriteJobs.add(_allJobs[index]);
        } else {
          _favoriteJobs.removeWhere((favJob) => favJob == job);
        }
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Work4Teen',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const NotificationsScreen(),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProfileScreen(userProfile: _userProfile),
                ),
              ).then((updatedProfile) {
                if (updatedProfile != null) {
                  setState(() {
                    _userProfile = updatedProfile;
                  });
                }
              });
            },
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Work'),
            Tab(text: 'Chat'),
            Tab(text: 'Selected'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.all(16.0),
                child: Text(
                  'Possible companies',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search by Candidate...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: const Icon(Icons.tune_outlined),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(8.0),
                  itemCount: _allJobs.length,
                  itemBuilder: (context, index) {
                    final job = _allJobs[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
                      child: JobTile(
                        job: job,
                        leading: _getChatLeadingIcon(job.company ?? ''),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => JobDetailScreen(job: job),
                            ),
                          );
                        },
                        onFavoriteChanged: _updateFavoriteStatus,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    labelText: 'Search for the User...',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: _filteredChats.length,
                  itemBuilder: (context, index) {
                    final chat = _filteredChats[index];
                    return ListTile(
                      leading: _getChatLeadingIcon(chat.companyName),
                      title: Text(chat.companyName),
                      subtitle: Text(chat.lastMessage),
                      trailing: Text(chat.time),
                      onTap: () {
                        if (chat.companyName != 'Bot-Bobrzhan') {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ChatScreenT(companyName: chat.companyName),
                            ),
                          );
                        } else {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const Bobrzhan(),
                            ),
                          );
                        }
                      },
                    );
                  },
                ),
              ),
            ],
          ),
          FavoritesScreen(
            initialFavoriteJobs: _favoriteJobs,
            onFavoriteChanged: (job) {
              final index = _allJobs.indexWhere((j) => j == job);
              if (index != -1) {
                setState(() {
                  _allJobs[index] = _allJobs[index].copyWith(isFavorite: !_allJobs[index].isFavorite);
                });
              }
            },
          ),
        ],
      ),
    );
  }
}