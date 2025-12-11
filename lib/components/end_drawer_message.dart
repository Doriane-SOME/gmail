import 'package:flutter/material.dart';

/// Drawer qui s’ouvre depuis la droite pour afficher les boîtes mail
class EndDrawerMessage extends StatelessWidget {
  const EndDrawerMessage({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      // Fond noir comme sur ta capture
      backgroundColor: Colors.black,
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Titre "Boîtes" + bouton "Fermer"
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Boîtes",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton(
                  onPressed: () => Navigator.of(context).maybePop(), // Fermer le drawer
                  child: const Text(
                    "Fermer",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            const Text(
              "MÀJ à l’instant",
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
            const SizedBox(height: 16),

            // Carte "Boîtes" (haut de la capture)
            _sectionCard(
              children: [
                _mailRow(
                  icon: Icons.inbox,
                  iconColor: Colors.blue,
                  label: "Toutes les boîtes",
                  count: "2806",
                  bold: true,
                ),
                const Divider(color: Colors.grey, height: 1),
                _mailRow(
                  icon: Icons.mail,
                  iconColor: Colors.blue,
                  label: "Gmail",
                  count: "2754",
                ),
                const Divider(color: Colors.grey, height: 1),
                _mailRow(
                  icon: Icons.mail_outline,
                  iconColor: Colors.blue,
                  label: "somedorian...6@gmail.com",
                  count: "52",
                ),
                const Divider(color: Colors.grey, height: 1),
                _mailRow(
                  icon: Icons.star_border,
                  iconColor: Colors.yellow,
                  label: "VIP",
                  count: "",
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Titre "Gmail"
            const Text(
              "Gmail",
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),

            // Carte "Gmail" (bas de la capture)
            _sectionCard(
              children: [
                _mailRow(
                  icon: Icons.inbox,
                  iconColor: Colors.blue,
                  label: "Réception",
                  count: "2754",
                  bold: true,
                ),
                const Divider(color: Colors.grey, height: 1),
                _mailRow(
                  icon: Icons.drafts,
                  iconColor: Colors.blue,
                  label: "Brouillons",
                  count: "12",
                ),
                const Divider(color: Colors.grey, height: 1),
                _mailRow(
                  icon: Icons.send,
                  iconColor: Colors.blue,
                  label: "Envoyés",
                  count: "",
                ),
                const Divider(color: Colors.grey, height: 1),
                _mailRow(
                  icon: Icons.report_gmailerrorred,
                  iconColor: Colors.blue,
                  label: "Indésirables",
                  count: "4",
                ),
                const Divider(color: Colors.grey, height: 1),
                _mailRow(
                  icon: Icons.delete,
                  iconColor: Colors.blue,
                  label: "Corbeille",
                  count: "",
                ),
                const Divider(color: Colors.grey, height: 1),
                _mailRow(
                  icon: Icons.archive,
                  iconColor: Colors.blue,
                  label: "Tous les e‑mails",
                  count: "2755",
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Carte arrondie sombre (bloc avec plusieurs lignes)
  Widget _sectionCard({required List<Widget> children}) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1C1C1E), // gris très foncé
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(children: children),
    );
  }

  /// Une ligne du menu (icône à gauche, texte, nombre, chevron)
  Widget _mailRow({
    required IconData icon,
    required Color iconColor,
    required String label,
    required String count,
    bool bold = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Icon(icon, color: iconColor, size: 26),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                color: Colors.white,
                fontSize: 17,
                fontWeight: bold ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ),
          if (count.isNotEmpty)
            Text(
              count,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),
            ),
          const SizedBox(width: 4),
          const Icon(Icons.chevron_right, color: Colors.grey),
        ],
      ),
    );
  }
}
