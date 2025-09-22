import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:simple_icons/simple_icons.dart';

class Candidate {
  final String name;
  final String party;
  final String electionId;
  final String? runningMate;

  Candidate({
    required this.name,
    required this.party,
    required this.electionId,
    this.runningMate,
  });
}

class Election {
  final String id;
  final String title;

  Election({required this.id, required this.title});
}

class ManageCandidatesPage extends StatelessWidget {
  final Color primaryColor;
  final Color accentColor;
  final bool isDarkMode;

  ManageCandidatesPage({
    super.key,
    required this.primaryColor,
    required this.accentColor,
    required this.isDarkMode,
  });

  final List<Election> elections = [
    Election(id: 'e1', title: 'Nigerian Presidential Election, 2027'),
    Election(id: 'e2', title: 'Speaker of the House Election, 2027'),
  ];

  final List<Candidate> candidates = [
    Candidate(name: 'Tinubu Bola Ahmed', party: 'APC', electionId: 'e1', runningMate: "Kashim Shettima"),
    Candidate(name: 'Peter Obi Gregory', party: 'LP', electionId: 'e1', runningMate: "Yusuf Datti Baba-Ahmed"),
    Candidate(name: 'Abubakar Atiku', party: 'PDP', electionId: 'e1'),
    Candidate(name: 'Kwankwaso Rabiu', party: 'NNPP', electionId: 'e1'),
    Candidate(name: 'Natasha Solomon', party: 'LP', electionId: 'e2'),
    Candidate(name: 'Jennifer Onyema', party: 'PDP', electionId: 'e2'),
    Candidate(name: 'Cyril Ikpomwosa', party: 'AB', electionId: 'e2'),
    Candidate(name: 'Sen. David Mark', party: 'FPP', electionId: 'e2'),
    Candidate(name: 'Gen. Tafawa Balewa', party: 'AA', electionId: 'e2'),
  ];

  @override
  Widget build(BuildContext context) {
    final bgColor = isDarkMode ? Colors.black : Colors.white;
    final textColor = isDarkMode ? Colors.white : Colors.black87;

    int crossAxisCount = MediaQuery.of(context).size.width > 900
        ? 3
        : MediaQuery.of(context).size.width > 600
            ? 2
            : 1;

    return Scaffold(
      backgroundColor: bgColor,
      // appBar: AppBar(
      //   title: const Text("Manage Candidates"),
      //   backgroundColor: isDarkMode ? Colors.grey[900] : Colors.grey[100],
      //   foregroundColor: textColor,
      //   elevation: 1,
      // ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: elections.length,
          physics: const BouncingScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 2.2 / 3,
          ),
          itemBuilder: (context, index) {
            final election = elections[index];
            final electionCandidates = candidates.where((c) => c.electionId == election.id).toList();

            return Card(
              color: isDarkMode ? Colors.grey[850] : Colors.grey[100],
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Column(
                        children: [
                          Icon(SimpleIcons.prometheus, size: 30, color: accentColor),
                          const SizedBox(height: 10),
                          Text(
                            election.title,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: textColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text("*Candidates", style: TextStyle(fontSize: 15, color: Colors.grey[600])),
                    const Divider(height: 20, thickness: 1),

                    Expanded(
                      child: electionCandidates.isEmpty
                          ? Center(
                              child: Text("No candidates added yet.",
                                  style: TextStyle(color: textColor.withOpacity(0.6))),
                            )
                          : ListView.separated(
                              itemCount: electionCandidates.length,
                              separatorBuilder: (_, __) => Divider(color: Colors.grey[400], height: 16),
                              itemBuilder: (context, i) {
                                final candidate = electionCandidates[i];
                                final initials = candidate.name
                                    .split(" ")
                                    .where((s) => s.isNotEmpty)
                                    .take(2)
                                    .map((e) => e[0])
                                    .join(".");

                                return ListTile(
                                  contentPadding: EdgeInsets.zero,
                                  leading: CircleAvatar(
                                    radius: 24,
                                    backgroundColor: primaryColor.withOpacity(0.8),
                                    child: Text(initials,
                                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                                  ),
                                  title: Text(candidate.name,
                                      style: TextStyle(color: textColor, fontWeight: FontWeight.w600)),
                                  subtitle: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text('Party: ${candidate.party}',
                                          style: TextStyle(color: textColor.withOpacity(0.7))),
                                      if (candidate.runningMate != null)
                                        Text('Vice: ${candidate.runningMate}',
                                            style: TextStyle(color: textColor.withOpacity(0.6), fontSize: 13)),
                                    ],
                                  ),
                                  trailing: PopupMenuButton<String>(
                                    icon: Icon(Symbols.more_vert, color: accentColor),
                                    onSelected: (value) {
                                      // handle actions here
                                    },
                                    itemBuilder: (context) => [
                                      const PopupMenuItem<String>(
                                        value: "edit",
                                        child: Row(
                                          children: [
                                            Icon(Icons.edit, size: 18),
                                            SizedBox(width: 10),
                                            Text("Edit"),
                                          ],
                                        ),
                                      ),
                                      const PopupMenuItem<String>(
                                        value: "delete",
                                        child: Row(
                                          children: [
                                            Icon(Icons.delete, size: 18),
                                            SizedBox(width: 10),
                                            Text("Delete"),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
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
