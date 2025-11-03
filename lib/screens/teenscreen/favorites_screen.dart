import 'package:flutter/material.dart';
import 'package:flutter_project/models/job.dart';
import 'package:flutter_project/widgets/job_tile.dart';

class FavoritesScreen extends StatefulWidget {
  final List<Job> initialFavoriteJobs;
  final Function(Job) onFavoriteChanged;

  const FavoritesScreen({
    super.key,
    required this.initialFavoriteJobs,
    required this.onFavoriteChanged,
  });

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  late List<Job> _favoriteJobs;

  @override
  void initState() {
    super.initState();
    _favoriteJobs = List.from(widget.initialFavoriteJobs);
  }

  void _toggleFavorite(Job job) {
    setState(() {
      if (_favoriteJobs.contains(job)) {
        _favoriteJobs.remove(job);
      } else {
        _favoriteJobs.add(job);
      }
      widget.onFavoriteChanged(job); 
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

  @override
  Widget build(BuildContext context) {
    if (_favoriteJobs.isEmpty) {
      return const Center(
        child: Text(
          'No favorites',
          style: TextStyle(fontSize: 18),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(8.0),
      itemCount: _favoriteJobs.length,
      itemBuilder: (context, index) {
        final job = _favoriteJobs[index];
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
          child: JobTile(
            job: job,
            leading: _getChatLeadingIcon(job.company ?? ''),
            trailing: IconButton(
              icon: Icon(
                _favoriteJobs.contains(job) ? Icons.favorite : Icons.favorite_border,
                color: _favoriteJobs.contains(job) ? Colors.red : null,
              ),
              onPressed: () => _toggleFavorite(job),
            ),
            onTap: () {
            },
            onFavoriteChanged: (Job updatedJob) {
              _toggleFavorite(updatedJob);
            },
          ),
        );
      },
    );
  }
}