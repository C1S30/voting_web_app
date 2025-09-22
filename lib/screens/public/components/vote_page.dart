import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:janus/core/utils/snackbar.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:simple_icons/simple_icons.dart';

class Candidate {
  final String name;
  final String party;
  final String electionId;
  final String? runningMate;
  final String? hashtag;

  Candidate({
    required this.name,
    required this.party,
    required this.electionId,
    this.runningMate,
    this.hashtag = ""
  });
}

class Election {
  final String id;
  final String title;

  Election({
    required this.id,
    required this.title,
  });
}

class VotePage extends StatefulWidget {
  final Color primaryColor;
  final Color accentColor;
  final bool isDarkMode;

  const VotePage({
    super.key,
    required this.primaryColor,
    required this.accentColor,
    required this.isDarkMode,
  });

  @override
  State<VotePage> createState() => _VotePageState();
}

class _VotePageState extends State<VotePage> {
  final List<Election> elections = [
    Election(id: 'e2', title: 'Speaker for the House of Representatives election, 2027'),
    Election(id: 'e1', title: 'Nigerian Presidential general election, 2024'),
    Election(id: 'e3', title: 'Computing Dept. class rep, 2025'),
    Election(id: 'e4', title: 'Vice Chancellor, AUL'),
  ];

  final List<Candidate> candidates = [
    Candidate(name: 'Tinubu Bola Ahmed', party: 'APC', electionId: 'e1', runningMate: "Kashim Shettima"),
    Candidate(name: 'Peter Obi Gregory', party: 'LP', electionId: 'e1', runningMate: "Yusuf Datti Baba-Ahmed", hashtag: "#ObiDatti2025"),
    Candidate(name: 'Abubakar Atiku', party: 'PDP', electionId: 'e1'),
    Candidate(name: 'Musa Mohammed Rabiu Kwankwaso', party: 'NNPP', electionId: 'e1'),

    Candidate(name: 'Natasha Solomon', party: 'LP', electionId: 'e2'),
    Candidate(name: 'Jennifer Onyema', party: 'PDP', electionId: 'e2'),
    Candidate(name: 'Cyril Ikpomwosa', party: 'AB', electionId: 'e2'),
    Candidate(name: 'Sen. David Mark', party: 'FPP', electionId: 'e2'),
    Candidate(name: 'Gen. Tafawa Balewa', party: 'AA', electionId: 'e2'),

    Candidate(name: 'Daniel Okon', party: 'APA', electionId: 'e3'),
    Candidate(name: 'Marvelous Okpala', party: 'APGA', electionId: 'e3'),
    Candidate(name: 'Honor Ebube', party: 'AA', electionId: 'e3'),

    Candidate(name: 'Daniel Okon', party: 'APA', electionId: 'e4'),
    Candidate(name: 'Marvelous Okpala', party: 'APGA', electionId: 'e4'),
    Candidate(name: 'Honor Ebube', party: 'AA', electionId: 'e4'),
  ];

  final Map<String, Candidate?> selectedVotes = {};

  void displaySnackbar() {
    CustomSnackBar.showSnackBar(context, SnackStatus.success, '');
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = widget.isDarkMode ? Colors.black : Colors.white;
    final cardColor = widget.isDarkMode ? Colors.grey[900]! : Colors.grey[100]!;
    final textColor = widget.isDarkMode ? Colors.white : Colors.black87;

    // Responsive columns
    int crossAxisCount = 1;
    double screenWidth = MediaQuery.of(context).size.width;
    if (screenWidth > 1180) {
      crossAxisCount = 3;
    } else if (screenWidth > 830) {
      crossAxisCount = 2;
    }

    return Scaffold(
      backgroundColor: bgColor,
      floatingActionButton: FloatingActionButton(onPressed: () {print(MediaQuery.sizeOf(context).width);}),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: GridView.builder(
          physics: const BouncingScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 8,
            mainAxisSpacing: 16,
            childAspectRatio: screenWidth > 830 ? 2.15 / 3 : (screenWidth > 610 ? 5/4.8 : 3/4),
          ),
          itemCount: elections.length,
          itemBuilder: (context, index) {
            final election = elections[index];
            final electionCandidates = candidates.where((c) => c.electionId == election.id).toList();
              
            return Container(
              margin: EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey[400]!, width: .3)
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 120,
                      child: Column(
                        children: [
                          const SizedBox(height: 15),
                          Icon(SimpleIcons.solidity, size: 30),
                          const SizedBox(height: 10),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Text(
                              election.title,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: textColor,
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
              
                    Padding(
                      padding: const EdgeInsets.only(left: 20),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text("*Candidates", style: TextStyle(fontSize: 19, color: Colors.grey)),
                      ),
                    ),
                    const SizedBox(height: 5),
              
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: DropdownButtonFormField<Candidate>(
                        isExpanded: true,
                        value: selectedVotes[election.id],
                        items: electionCandidates.map((candidate) {
                          final runningMate = candidate.runningMate != null ? " ${candidate.runningMate}" : "";
                          return DropdownMenuItem(
                            value: candidate,
                            child: Text(
                              overflow: TextOverflow.ellipsis,
                              runningMate.isNotEmpty 
                                ? '${candidate.name} - $runningMate (${candidate.party})'
                                : '${candidate.name} (${candidate.party})',
                                style: TextStyle(fontSize: 17, overflow: TextOverflow.ellipsis)),
                          );
                        }).toList(),
                        onChanged: (Candidate? value) {
                          setState(() {
                            selectedVotes[election.id] = value;
                          });
                        },
                        dropdownColor: cardColor,
                        hint: Text("--Select a candidate--", style: TextStyle(fontSize: 18)),
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.grey[widget.isDarkMode ? 850 : 300],
                          prefix: selectedVotes[election.id] == null 
                            ? null
                            : Text("(${selectedVotes[election.id]!.party}) ", style: TextStyle(fontSize: 17)),
                          // prefixIcon: selectedVotes[election.id] == null 
                          //   ? null 
                          //   : (selectedVotes[election.id]?.runningMate == null 
                          //     ? Icon(Symbols.person, size: 23, color: Colors.black87) 
                          //     : Icon(Symbols.group, size: 23, color: Colors.black87)),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(5),
                            borderSide: BorderSide(
                              width: .2, color: Colors.grey
                            )
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(5),
                            borderSide: BorderSide(
                              width: .2, color: Colors.grey
                            )
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(5),
                            borderSide: BorderSide(
                              width: .2, color: Colors.grey
                            )
                          ),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                        ),
                      ),
                    ),
                    Expanded(
                      child: DottedBorder(
                        options: RoundedRectDottedBorderOptions(
                          radius: Radius.circular(5),
                          padding: EdgeInsets.zero,
                          color: Colors.black45,
                          borderPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 10)
                        ),
                        child: Container(
                          margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                          padding: EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(5)
                          ),
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.grey[200],
                              border: Border.all(width: .2, color: Colors.grey),
                              borderRadius: BorderRadius.circular(0)
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      padding: EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                        color: Colors.grey[50],
                                        shape: BoxShape.circle
                                      ),
                                      child: Icon(Icons.person, size: 25,)
                                    ),
                                    const SizedBox(height: 2),
                                                        
                                    Text("#Insert party banner", style: TextStyle(fontSize: 20, color: Colors.grey[400]))
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
              
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                      child: MaterialButton(
                        color: Color(0xffb2f35f),
                        padding: EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(5)
                        ),
                        onPressed: selectedVotes[election.id] != null ? () {
                          displaySnackbar();
                        } : null,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text("Vote ${selectedVotes[election.id]?.hashtag ?? ""}", style: TextStyle(
                              fontSize: 22, color: Colors.black)
                            ),

                            if (selectedVotes[election.id] != null) ...[
                              const SizedBox(width: 5),
                              Icon(Symbols.fingerprint, size: 23, color: Colors.black)
                            ]
                          ],
                        ),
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
