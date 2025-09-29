import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';
import 'package:flutter/services.dart';
// section
import '../../../core/models/user_profile.dart';
import '../../../core/services/settings_storage.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  // section

  @override
  Widget build(BuildContext context) {
    final Map<dynamic, dynamic>? args = Get.arguments as Map<dynamic, dynamic>?;
    final int score = args?['score'] as int? ?? 0;
    final int correct = args?['correct'] as int? ?? 0;
    final int wrong = args?['wrong'] as int? ?? 0;
    final String category = args?['category'] as String? ?? '';
    final String difficulty = args?['difficulty'] as String? ?? '';
    return FutureBuilder<UserProfile?>(
      future: SettingsStorage.loadUserProfile(),
      builder: (BuildContext context, AsyncSnapshot<UserProfile?> snap) {
        final UserProfile? profile = snap.data;
        // section
        final String userName = profile?.name ?? '';
        final String subject = 'Game Results';
        final String body = [
          if (userName.isNotEmpty) 'Hello $userName,',
          'Score: $score',
          'Correct: $correct',
          'Wrong: $wrong',
          if (category.isNotEmpty) 'Category: $category',
          if (difficulty.isNotEmpty) 'Difficulty: $difficulty',
        ].join('\n');
        return Scaffold(
          appBar: AppBar(title: const Text('Results')),
          body: OrientationBuilder(
            builder: (BuildContext context, Orientation orientation) {
              final bool isPortrait = orientation == Orientation.portrait;
              final Widget content = Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Text('Score: $score', style: Theme.of(context).textTheme.headlineSmall),
                  const SizedBox(height: 8),
                  Text('Correct: $correct'),
                  Text('Wrong: $wrong'),
                  const SizedBox(height: 8),
                  Text('Category: $category'),
                  Text('Difficulty: $difficulty'),
                  const Spacer(),
                  const SizedBox(height: 8),
                  OutlinedButton(
                    onPressed: () => Share.share(body, subject: subject),
                    child: const Text('Share results'),
                  ),
                  TextButton(
                    onPressed: () async {
                      await Clipboard.setData(ClipboardData(text: body));
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Results copied')));
                      }
                    },
                    child: const Text('Copy results'),
                  ),
                ],
              );
              return Padding(
                padding: const EdgeInsets.all(16),
                child: isPortrait
                    ? content
                    : Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Expanded(child: content),
                        ],
                      ),
              );
            },
          ),
        );
      },
    );
  }
}
