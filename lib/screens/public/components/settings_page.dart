import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:simple_icons/simple_icons.dart';

class SettingsPage extends StatefulWidget {
  final bool isDarkMode;
  final Color primaryColor;
  final Color accentColor;
  final VoidCallback? toggleTheme;

  const SettingsPage({
    super.key,
    required this.isDarkMode,
    required this.primaryColor,
    required this.accentColor,
    this.toggleTheme,
  });

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  String walletAddress = '';
  String? nin;
  String? ninError;
  final TextEditingController _ninController = TextEditingController();
  bool isLoading = false;

  bool get isWalletConnected => walletAddress.isNotEmpty;
  bool get isSupported => true;

  Future<void> connectWallet() async {
    setState(() => isLoading = true);

    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      walletAddress = "0x5A8c...4D90";
      isLoading = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Wallet connected successfully!')),
    );
  }

  void _submitNIN() {
    final input = _ninController.text.trim();
    if (input.length != 11 || !RegExp(r'^\d{11}$').hasMatch(input)) {
      setState(() => ninError = 'NIN must be exactly 11 digits');
    } else {
      setState(() {
        nin = input;
        ninError = null;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('NIN linked successfully!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final textColor = widget.isDarkMode ? Colors.white : Colors.black87;
    final bgColor = widget.isDarkMode ? Colors.black : Colors.white;
    final cardColor = widget.isDarkMode ? Colors.grey[900]! : Colors.grey[100]!;

    return Scaffold(
      backgroundColor: bgColor,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: isSupported
            ? SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildProfileCard(cardColor, textColor),
                    const SizedBox(height: 30),
                    _buildSectionTitle("Wallet Information", textColor),
                    const SizedBox(height: 12),
                    _buildWalletCard(cardColor, textColor),
                    const SizedBox(height: 30),
                    _buildSectionTitle("Link NIN", textColor),
                    const SizedBox(height: 12),
                    _buildNINCard(cardColor, textColor),
                    const SizedBox(height: 30),
                    _buildSectionTitle("Preferences", textColor),
                    const SizedBox(height: 12),
                    _buildThemeToggleCard(cardColor, textColor),
                  ],
                ),
              )
            : _buildUnsupportedUI(textColor),
      ),
    );
  }

  Widget _buildProfileCard(Color cardColor, Color textColor) {
    return Card(
      color: cardColor,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: CircleAvatar(
          radius: 26,
          backgroundColor: widget.primaryColor,
          child: const Icon(Icons.person, color: Colors.white),
        ),
        title: Text('Jane Doe',
            style: TextStyle(color: textColor, fontWeight: FontWeight.bold, fontSize: 18)),
        subtitle: Text(
          'jane.doe@example.com\nNIN: ${nin ?? "Not linked"}',
          style: TextStyle(color: textColor.withOpacity(0.7), fontSize: 17),
        ),
        isThreeLine: true,
      ),
    );
  }

  Widget _buildWalletCard(Color cardColor, Color textColor) {
    return Card(
      color: cardColor,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(Symbols.wallet, color: widget.accentColor),
        title: Text(
          isWalletConnected ? 'Wallet: $walletAddress' : 'No wallet linked',
          style: TextStyle(color: textColor),
        ),
        trailing: isLoading
            ? const CircularProgressIndicator()
            : ElevatedButton.icon(
                onPressed: connectWallet,
                style: ElevatedButton.styleFrom(
                  backgroundColor: isWalletConnected ? Colors.green[600] : Colors.deepOrange,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                ),
                icon: Icon(isWalletConnected ? Icons.link_off : Icons.link),
                label: Text(isWalletConnected ? 'Re-link' : 'Link MetaMask'),
              ),
      ),
    );
  }

  Widget _buildNINCard(Color cardColor, Color textColor) {
    return Card(
      color: cardColor,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: nin == null
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Enter your 11-digit NIN:", style: TextStyle(fontSize: 16, color: textColor)),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _ninController,
                    keyboardType: TextInputType.number,
                    maxLength: 11,
                    style: TextStyle(color: textColor),
                    decoration: InputDecoration(
                      counterText: "",
                      hintText: 'e.g. 12345678901',
                      hintStyle: TextStyle(color: Colors.grey),
                      errorText: ninError,
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: widget.accentColor),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: widget.primaryColor, width: 2),
                      ),
                      errorBorder: const OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.red),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerRight,
                    child: ElevatedButton.icon(
                      onPressed: _submitNIN,
                      icon: const Icon(Symbols.verified_user, size: 20),
                      label: const Text("Submit NIN"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: widget.primaryColor,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                      ),
                    ),
                  )
                ],
              )
            : Row(
                children: [
                  Icon(Symbols.verified_user, color: Colors.green),
                  const SizedBox(width: 10),
                  Text("NIN linked: $nin",
                      style: TextStyle(fontSize: 17, color: Colors.greenAccent)),
                ],
              ),
      ),
    );
  }

  Widget _buildThemeToggleCard(Color cardColor, Color textColor) {
    return Card(
      color: cardColor,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: SwitchListTile(
        title: Text('Dark Mode', style: TextStyle(color: textColor)),
        secondary: Icon(
          widget.isDarkMode ? Icons.dark_mode : Icons.light_mode,
          color: widget.accentColor,
        ),
        value: widget.isDarkMode,
        onChanged: (_) => widget.toggleTheme?.call(),
      ),
    );
  }

  Widget _buildUnsupportedUI(Color textColor) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(SimpleIcons.meta, size: 60, color: Colors.orange),
          const SizedBox(height: 16),
          Text(
            'MetaMask is not supported in this environment',
            style: TextStyle(fontSize: 18, color: textColor),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, Color textColor) {
    return Text(
      title,
      style: TextStyle(fontSize: 18, color: textColor, fontWeight: FontWeight.bold),
    );
  }
}
