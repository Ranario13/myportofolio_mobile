import 'package:flutter/material.dart';
import 'package:myportofolio_mobile/models/experience.dart';
import 'package:myportofolio_mobile/models/skill.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:provider/provider.dart';

class PortfolioSectionsScreen extends StatefulWidget {
  const PortfolioSectionsScreen({super.key});

  @override
  State<PortfolioSectionsScreen> createState() =>
      _PortfolioSectionsScreenState();
}

class _PortfolioSectionsScreenState extends State<PortfolioSectionsScreen> {
  late Future<(List<Skill>, List<Experience>)> _future;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<(List<Skill>, List<Experience>)> _load() async {
    final api = context.read<ApiClient>();
    final results = await Future.wait([api.getSkills(), api.getExperiences()]);
    return (results[0] as List<Skill>, results[1] as List<Experience>);
  }

  void _reload() => setState(() => _future = _load());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Skills & Experience')),
      body: FutureBuilder<(List<Skill>, List<Experience>)>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Gagal memuat data: ${snapshot.error}'));
          }
          final data = snapshot.data!;
          return RefreshIndicator(
            onRefresh: () async => _reload(),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16),
              children: [
                const Text(
                  'Skills',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                ...data.$1.map(
                  (skill) => ListTile(
                    title: Text(skill.name),
                    subtitle: Text(
                      '${skill.category} • ${skill.proficiencyLevel}%\n${skill.description}',
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Experience',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                ...data.$2.map(
                  (experience) => ListTile(
                    title: Text(experience.title),
                    subtitle: Text(
                      '${experience.category}\n${experience.description}',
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
