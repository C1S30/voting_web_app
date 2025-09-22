import 'package:flutter/material.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';

class MyVotesPage extends StatelessWidget {
  final bool isDarkMode;
  final Color primaryColor;
  final Color accentColor;

  MyVotesPage({
    super.key,
    required this.isDarkMode,
    required this.primaryColor,
    required this.accentColor,
  });

  final List<Map<String, dynamic>> myVotes = [
    {
      'election': 'Governor of Lagos state, 2026',
      'party': "",
      'candidate': "", // Not revealed yet
      'date': 'Tue, 20/05/2025',
      'isVerified': false,
    },
    {
      'election': 'Speaker for the House of Representatives, 2026',
      'party': "LP",
      'candidate': 'Natasha Solomon',
      'date': 'Sun, 12/10/2025',
      'isVerified': true,
    },
    {
      'election': 'Governor of Calabar state, 2025',
      'party': "",
      'candidate': "",
      'date': 'Sun, 08/06/2025',
      'isVerified': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final bgColor = isDarkMode ? Colors.black : Colors.white;
    final cardColor = isDarkMode ? Colors.grey[900]! : Colors.grey[100]!;
    final textColor = isDarkMode ? Colors.white : Colors.black87;
    double screenWidth = MediaQuery.sizeOf(context).width;

    return Scaffold(
      backgroundColor: bgColor,
      floatingActionButton: FloatingActionButton(onPressed: () {print(MediaQuery.sizeOf(context).width);}),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView.builder(
          itemCount: myVotes.length,
          itemBuilder: (context, index) {
            final Map<String, dynamic> vote = myVotes[index];
            final String election = vote['election'];
            final String date = vote['date'];
            final bool isVerified = vote['isVerified'];
            final String candidate = vote['candidate'];
            final String party = vote['party'];

            // Avatar initials from election title
            String initials = candidate.split(" ").where((w) => w.length > 1).take(2).map((w) => w[0]).join(".");
        
            return Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: EdgeInsets.symmetric(vertical: 15, horizontal: 15),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(8),
                border: BorderDirectional(
                  start: BorderSide(color: Color(0xffb2f35f), width: 3)
                )
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        margin: EdgeInsets.only(right: 15),
                        padding: EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: Color(0xff2c3d3f),
                          shape: BoxShape.circle,
                        ),
                        child: candidate.isNotEmpty
                          ? Text(initials, style: TextStyle(fontSize: 18, color: Colors.white))
                          : Icon(Symbols.person_off, size: 25, color: Colors.white),
                      ),
                      
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(election, style: TextStyle(
                              color: textColor, 
                              height: 1.3,
                              fontSize: 20, 
                              fontWeight: FontWeight.w600,
                              overflow: TextOverflow.clip
                            )),
                            const SizedBox(height: 8),
                        
                            Row(
                              children: [
                                Icon(
                                  isVerified ? Symbols.how_to_reg : Symbols.remove_done, 
                                  size: 22
                                ),
                                Text(isVerified ? ": $candidate ($party)" : ": (Not verified)", style: TextStyle(
                                  fontSize: 18, color: Colors.black87
                                ))
                              ],
                            ),

                            Row(
                              children: [
                                Icon(Symbols.calendar_month, size: 19),
                                Text(": $date", style: TextStyle(
                                  fontSize: 18, color: Colors.black87
                                )),
                              ],
                            )
                          ],
                        ),
                      ),
                  
                      if (screenWidth > 550) Padding(
                        padding: const EdgeInsets.only(left: 30),
                        child: MaterialButton(
                          minWidth: 130,
                          padding: EdgeInsets.symmetric(horizontal: 25, vertical: 15),
                          color: isVerified ? Color(0xff2c3d3f) : Colors.grey[300],
                          textColor: isVerified ? Colors.white : Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(5)
                          ),
                          onPressed: () {},
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (isVerified) ...[
                                Icon(Symbols.verified, size: 20),
                                const SizedBox(width: 5),
                              ],
                                
                              Text(isVerified ? "Verified" : "Verify", style: TextStyle(fontSize: 18))
                            ],
                          ),
                        ),
                      )
                    ]
                  ),
                  
                  if (screenWidth <= 550) ...[
                    const SizedBox(height: 10),

                    Padding(
                      padding: const EdgeInsets.only(left: 0),
                      child: MaterialButton(
                        minWidth: 130,
                        padding: EdgeInsets.symmetric(
                            horizontal: 25, vertical: 15),
                        color:
                            isVerified ? Color(0xff2c3d3f) : Colors.grey[300],
                        textColor: isVerified ? Colors.white : Colors.black,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(5)),
                        onPressed: () {},
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (isVerified) ...[
                              Icon(Symbols.verified, size: 20),
                              const SizedBox(width: 5),
                            ],
                            Text(isVerified ? "Verified" : "Verify",
                                style: TextStyle(fontSize: 18))
                          ],
                        ),
                      ),
                    )
                  ]
                ],
              )

              // child: Padding(
              //   padding: const EdgeInsets.symmetric(vertical: 12),
              //   child: ListTile(
              //     leading: CircleAvatar(
              //       radius: 25,
              //       backgroundColor: Color(0xff2c3d3f),
              //       child: candidate.isNotEmpty ? Text(
              //         initials, 
              //         style: const TextStyle(fontSize: 18, color: Colors.white)
              //       ) : Icon(Symbols.person_off, size: 25),
              //     ),
              //     title: Text(
              //       election,
              //       style: TextStyle(
              //         color: textColor,
              //         fontWeight: FontWeight.bold,
              //         fontSize: 20,
              //       ),
              //     ),
              //     subtitle: Padding(
              //       padding: const EdgeInsets.only(top: 6),
              //       child: RichText(
              //         text: TextSpan(
              //           style: TextStyle(color: textColor.withOpacity(0.8), fontSize: 16, fontFamily: "Aladin"),
              //           children: [
              //             TextSpan(text: "Voted for: "),
              //             if (isVerified && candidate.isNotEmpty)
              //               TextSpan(
              //                   text: "$candidate ($party)",
              //                   style: const TextStyle(fontWeight: FontWeight.w600))
              //             else
              //               TextSpan(
              //                   text: "(Not verified)",
              //                   style: const TextStyle()),
              //             TextSpan(text: "\nDate: $date"),
              //           ],
              //         ),
              //       ),
              //     ),
              //     trailing: MaterialButton(
              //       minWidth: 130,
              //       padding: EdgeInsets.symmetric(horizontal: 25, vertical: 15),
              //       color: isVerified ? Color(0xff2c3d3f) : Colors.grey[300],
              //       textColor: isVerified ? Colors.white : Colors.black,
              //       shape: RoundedRectangleBorder(
              //         borderRadius: BorderRadiusGeometry.circular(5)
              //       ),
              //       onPressed: () {},
              //       child: Row(
              //         mainAxisSize: MainAxisSize.min,
              //         children: [
              //           if (isVerified) ...[
              //             Icon(Symbols.verified, size: 20),
              //             const SizedBox(width: 5),
              //           ],
        
              //           Text(isVerified ? "Verified" : "Verify", style: TextStyle(fontSize: 18))
              //         ],
              //       ),
              //     ),
              //   ),
              // ),

            );
          },
        ),
      ),
    );
  }
}
