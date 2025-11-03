import 'package:flutter/material.dart';
import '../models/job.dart';

class JobTile extends StatefulWidget {
  const JobTile({
    super.key,
    required this.job,
    required this.onTap,
    this.leading,
    this.trailing,
    this.title,
    this.subtitle,
    required this.onFavoriteChanged,
  });

  final Job job;
  final VoidCallback onTap;
  final Widget? leading;
  final Widget? trailing;
  final Widget? title;
  final Widget? subtitle;
  final Function(Job) onFavoriteChanged; 

  @override
  State<JobTile> createState() => _JobTileState();
}

class _JobTileState extends State<JobTile> {
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4.0),
      child: ListTile(
        leading: widget.leading,
        title: widget.title ?? Text(widget.job.title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: widget.subtitle ?? Text('${widget.job.company ?? ''} • ${widget.job.location ?? ''}'),
        trailing: widget.trailing ??
            IconButton(
              icon: Icon(
                widget.job.isFavorite ? Icons.favorite : Icons.favorite_border,
                color: widget.job.isFavorite ? Colors.red : null,
              ),
              onPressed: () {
                // Вызываем переданную функцию
                widget.onFavoriteChanged(widget.job);
              },
            ),
        onTap: widget.onTap,
      ),
    );
  }
}