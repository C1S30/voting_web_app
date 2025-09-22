import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

class Logo extends StatelessWidget {
  const Logo({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(Symbols.fingerprint, color: Color(0xffb2f35f), size: 28),
        const SizedBox(width: 2),
        Text("OpenPoll", style: TextStyle(color: Colors.white, fontSize: 30)),
      ],
    );
  }
}
