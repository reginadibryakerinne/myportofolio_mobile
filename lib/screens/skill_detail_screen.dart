import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/skill.dart';

class SkillDetailScreen extends StatelessWidget {
  const SkillDetailScreen({required this.skill, super.key});

  final Skill skill;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(skill.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (skill.thumbnail.isNotEmpty) ...[
              Center(
                child: Image.network(
                  skill.thumbnail,
                  height: 160,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.broken_image, size: 64),
                ),
              ),
              const SizedBox(height: 16),
            ],
            Text(skill.title, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            Text('Category: ${skill.categoryDisplay}'),
            const SizedBox(height: 8),
            Text('Description: ${skill.description}'),
            const SizedBox(height: 8),
            Text('Stars: ${skill.starCount}'),
            Text('Starred by you: ${skill.isStarred ? 'Yes' : 'No'}'),
            Text(
              'Starred by: ${skill.starredByNames.isEmpty ? '-' : skill.starredByNames.join(', ')}',
            ),
          ],
        ),
      ),
    );
  }
}
