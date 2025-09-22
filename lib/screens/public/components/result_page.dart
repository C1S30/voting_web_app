import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:simple_icons/simple_icons.dart';

  String? commaSeparator(String value) {
    if (value.length <= 3) {
      return value;
    }

    int length = value.length;
    String newDigit = "";
    for (int i = 0; i < length ~/ 3; i++) {
      newDigit = ",${value.substring(value.length - 3)}$newDigit";
      value = value.substring(0, value.length - 3);

      if (value.length <= 3) {
        newDigit = value + newDigit;
      }
    }

    return newDigit;
  }

class CandidateResult {
  final String name;
  final String? runningMate;
  final String party;
  final int votes;
  final String electionId;
  final String? fullParty;

  CandidateResult(
      {required this.name,
      this.runningMate,
      required this.party,
      required this.votes,
      required this.electionId,
      this.fullParty});
}

class Election {
  final String id;
  final String title;

  Election({required this.id, required this.title});
}

class ResultsPage extends StatelessWidget {
  final Color primaryColor;
  final Color accentColor;
  final bool isDarkMode;

  ResultsPage({
    super.key,
    required this.primaryColor,
    required this.accentColor,
    required this.isDarkMode,
  });

  final List<Election> elections = [
    Election(id: 'e1', title: 'Nigerian Presidential Election 2024'),
    Election(id: 'e2', title: 'Speaker of the House Election 2027'),
  ];

  final List<CandidateResult> results = [
    CandidateResult(name: 'Tinubu Bola Ahmed', party: 'APC', votes: 3200, electionId: 'e1'),
    CandidateResult(name: 'Peter Obi Gregory', runningMate: "Yusuf Datti Baba-Ahmed", party: 'LP', fullParty: "Labour Party", votes: 4800, electionId: 'e1'),
    CandidateResult(name: 'Atiku Abubakar', party: 'PDP', votes: 2100, electionId: 'e1'),
    CandidateResult(name: 'Rabiu Kwankwaso', party: 'NNPP', votes: 900, electionId: 'e1'),

    CandidateResult(name: 'Natasha Solomon', party: 'LP', votes: 2500, electionId: 'e2'),
    CandidateResult(name: 'Jennifer Onyema', party: 'PDP', fullParty: "Peoples Democratic Party", votes: 2800, electionId: 'e2'),
    CandidateResult(name: 'Sen. David Mark', party: 'FPP', votes: 2200, electionId: 'e2'),
  ];

  @override
  Widget build(BuildContext context) {
    final textColor = isDarkMode ? Colors.white : Colors.black87;
    final bgColor = isDarkMode ? Colors.black : Colors.white;
    final cardColor = isDarkMode ? Colors.grey[900]! : Colors.grey[100]!;

    // Responsive layout
    final screenWidth = MediaQuery.of(context).size.width;
    double cardMultiplier = 0.4;
    if (screenWidth < 950) {
      cardMultiplier = 0.43;
    } else if (screenWidth < 885) {
      cardMultiplier = 0.423;
    } else if (screenWidth < 835) {
      cardMultiplier = 0.42;
    } else if (screenWidth < 800) {
      cardMultiplier = 0.85;
    } else if (screenWidth < 760) {
      cardMultiplier = 0.84;
    }

    return Scaffold(
      backgroundColor: bgColor,
      floatingActionButton: FloatingActionButton(onPressed: () {
        print(screenWidth / 3);
      }),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: elections.length,
          itemBuilder: (context, index) {
            final election = elections[index];
            final electionResults = results
              .where((r) => r.electionId == election.id)
              .toList()
              ..sort((a, b) => b.votes.compareTo(a.votes));
            final int totalVotes = electionResults.fold(0, (sum, r) => sum + r.votes);
            final topVotes = electionResults.isNotEmpty ? electionResults.first.votes : 0;

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Container(
                width: 450, // Responsive card width
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: buildElectionCard(
                    context, 
                    election, 
                    electionResults, 
                    totalVotes, 
                    topVotes, 
                    textColor, 
                    accentColor, 
                    primaryColor
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

Widget buildElectionCard(
  BuildContext context,
  Election election,
  List<CandidateResult> electionResults,
  int totalVotes,
  int topVotes,
  Color textColor,
  Color accentColor,
  Color primaryColor,
) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      Icon(SimpleIcons.electron, size: 32, color: accentColor),
      const SizedBox(height: 10),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Text(
          election.title,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
      ),
      const SizedBox(height: 15),

      // Main result list
      Expanded(
        child: electionResults.isEmpty
            ? Center(
                child: Text('No results yet.',
                    style: TextStyle(color: textColor.withOpacity(0.6))),
              )
            : ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                separatorBuilder: (_, __) => const Divider(),
                itemCount: electionResults.length,
                itemBuilder: (context, i) {
                  final res = electionResults[i];
                  final double percent =
                      totalVotes == 0 ? 0 : res.votes / totalVotes;

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Symbols.person,
                              color:
                                  i == 0 ? accentColor : Colors.grey),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              '${res.name} (${res.party})',
                              style: TextStyle(
                                color: textColor,
                                fontWeight: i == 0
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                                fontSize: 16,
                              ),
                            ),
                          ),
                          Text(
                            '${commaSeparator(res.votes.toString())} votes',
                            style: TextStyle(
                              color: textColor.withOpacity(0.75),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      LinearProgressIndicator(
                        value: percent,
                        backgroundColor: Colors.grey[300],
                        color: i == 0
                            ? accentColor
                            : primaryColor.withOpacity(0.8),
                        minHeight: 6,
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ],
                  );
                },
              ),
      ),

      const SizedBox(height: 20),

      // Summary info (non-scrolling)
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Symbols.groups, size: 19),
                const SizedBox(width: 6),
                Text(
                  ': ${commaSeparator(totalVotes.toString())} voters',
                  style: TextStyle(
                      fontSize: 16, color: textColor.withOpacity(0.7)),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Symbols.award_star, size: 19),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    electionResults.isNotEmpty
                        ? electionResults[0].runningMate == null
                            ? ': ${electionResults[0].name}'
                            : ': ${electionResults[0].name} / ${electionResults[0].runningMate}'
                        : '',
                    style: TextStyle(
                      overflow: TextOverflow.clip,
                      fontSize: 16,
                      color: textColor.withOpacity(0.7),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Symbols.flag, size: 19),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    electionResults.isNotEmpty
                        ? ': ${electionResults[0].fullParty ?? electionResults[0].party} - ${commaSeparator(topVotes.toString())} votes'
                        : '',
                    style: TextStyle(
                      overflow: TextOverflow.clip,
                      fontSize: 16,
                      color: textColor.withOpacity(0.7),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ],
  );
}

