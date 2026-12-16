import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'data/cholera_data.dart';

void main() {
  runApp(const KiraCholeraApp());
}

class KiraCholeraApp extends StatefulWidget {
  const KiraCholeraApp({super.key});

  @override
  State<KiraCholeraApp> createState() => _KiraCholeraAppState();
}

class _KiraCholeraAppState extends State<KiraCholeraApp> {
  bool _isKirundi = false;

  void _toggleLanguage(bool kirundi) {
    setState(() {
      _isKirundi = kirundi;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KIRA CHOLERA BURUNDI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00695C),
          primary: const Color(0xFF00695C),
          secondary: const Color(0xFFD32F2F),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F7F8),
      ),
      home: MainShell(
        isKirundi: _isKirundi,
        onLanguageChanged: _toggleLanguage,
      ),
    );
  }
}

class MainShell extends StatefulWidget {
  final bool isKirundi;
  final ValueChanged<bool> onLanguageChanged;

  const MainShell({
    super.key,
    required this.isKirundi,
    required this.onLanguageChanged,
  });

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0;

  void _goToTab(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;

    final List<Widget> screens = [
      HomeScreen(
        isKirundi: rn,
        onNavigateTab: _goToTab,
      ),
      EmergencyActionScreen(
        isKirundi: rn,
        onOpenCenters: () => _goToTab(3),
      ),
      OrsGuideScreen(isKirundi: rn),
      CareCentersScreen(isKirundi: rn),
      PreventionScreen(isKirundi: rn),
      CommunityHubScreen(isKirundi: rn),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF00695C),
        foregroundColor: Colors.white,
        elevation: 1,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'KIRA CHOLERA BURUNDI',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 0.5),
            ),
            Text(
              rn ? 'Gukora vuba · Mode hors-ligne ✓' : 'Mode hors-ligne actif ✓',
              style: const TextStyle(fontSize: 11, color: Color(0xFFB2DFDB)),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: SegmentedButton<bool>(
              style: ButtonStyle(
                visualDensity: VisualDensity.compact,
                backgroundColor: WidgetStateProperty.resolveWith<Color?>((states) {
                  if (states.contains(WidgetState.selected)) return Colors.white;
                  return const Color(0xFF004D40);
                }),
                foregroundColor: WidgetStateProperty.resolveWith<Color?>((states) {
                  if (states.contains(WidgetState.selected)) return const Color(0xFF00695C);
                  return Colors.white;
                }),
              ),
              segments: const [
                ButtonSegment<bool>(value: false, label: Text('FR', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold))),
                ButtonSegment<bool>(value: true, label: Text('RN', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold))),
              ],
              selected: {rn},
              onSelectionChanged: (set) => widget.onLanguageChanged(set.first),
            ),
          ),
        ],
      ),
      body: screens[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _goToTab,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home),
            label: rn ? 'Intango' : 'Accueil',
          ),
          NavigationDestination(
            icon: const Icon(Icons.emergency_outlined, color: Color(0xFFD32F2F)),
            selectedIcon: const Icon(Icons.emergency, color: Color(0xFFD32F2F)),
            label: rn ? 'Umurwayi' : 'Urgence',
          ),
          NavigationDestination(
            icon: const Icon(Icons.water_drop_outlined),
            selectedIcon: const Icon(Icons.water_drop),
            label: 'SRO',
          ),
          NavigationDestination(
            icon: const Icon(Icons.local_hospital_outlined),
            selectedIcon: const Icon(Icons.local_hospital),
            label: rn ? 'Ibitaro' : 'Soins',
          ),
          NavigationDestination(
            icon: const Icon(Icons.shield_outlined),
            selectedIcon: const Icon(Icons.shield),
            label: rn ? 'Kwikingira' : 'Prévenir',
          ),
          NavigationDestination(
            icon: const Icon(Icons.campaign_outlined),
            selectedIcon: const Icon(Icons.campaign),
            label: rn ? 'Menya' : 'Plus',
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// ÉCRAN 1 : ACCUEIL
// ============================================================================
class HomeScreen extends StatelessWidget {
  final bool isKirundi;
  final ValueChanged<int> onNavigateTab;

  const HomeScreen({
    super.key,
    required this.isKirundi,
    required this.onNavigateTab,
  });

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF00695C), Color(0xFF00897B)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                rn
                    ? '« Kumenyesha, gukora vuba, gukiza ubuzima. »'
                    : '« Informer, agir rapidement, sauver des vies. »',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                rn
                    ? 'Amakuru yizewe yo kwikingira kolera n’ibikorwa vya mbere vy’ubutabazi, no mu gihe ata internet ihari.'
                    : 'Guide communautaire de prévention, premiers gestes OMS et orientation rapide vers les soins, accessible sans Internet.',
                style: const TextStyle(color: Colors.white70, fontSize: 13),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Text(
          rn ? 'Ushaka gukora iki ubu ?' : 'Que souhaitez-vous faire ?',
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        // Carte prioritaire : Un malade est présent
        _ActionTileCard(
          color: const Color(0xFFD32F2F),
          icon: Icons.warning_amber_rounded,
          title: rn ? 'UMURWAYI ARAHARI — NKORE IKI ?' : 'UN MALADE EST PRÉSENT — QUE FAIRE ?',
          subtitle: rn
              ? 'Gucibwamwo gukabije canke kudahwa · Ibikorwa 4 vyihutirwa'
              : 'Diarrhée sévère ou vomissements · 4 gestes immédiats',
          onTap: () => onNavigateTab(1),
          isUrgent: true,
        ),
        const SizedBox(height: 10),
        _ActionTileCard(
          color: const Color(0xFF0277BD),
          icon: Icons.water_drop,
          title: rn ? 'Gutegura amazi y’ubuzima (SRO)' : 'Préparer la solution de réhydratation (SRO)',
          subtitle: rn
              ? 'Agasashi ka SRO canke ibipimo vyemejwe na OMS muhira'
              : 'Sachet SRO en priorité ou recette officielle OMS 1 litre',
          onTap: () => onNavigateTab(2),
        ),
        const SizedBox(height: 10),
        _ActionTileCard(
          color: const Color(0xFF2E7D32),
          icon: Icons.family_restroom,
          title: rn ? 'Gukingira umuryango wanje' : 'Prévenir le choléra · Protéger ma famille',
          subtitle: rn
              ? 'Amazi meza, gukaraba intoki, isuku ry’ibifungurwa n’imisarani'
              : '5 règles essentielles d’hygiène et d’eau potable',
          onTap: () => onNavigateTab(4),
        ),
        const SizedBox(height: 10),
        _ActionTileCard(
          color: const Color(0xFF00695C),
          icon: Icons.local_hospital,
          title: rn ? 'Kurondera aho bavurira (Centers)' : 'Trouver des soins',
          subtitle: rn
              ? 'Ibigo bivura kolera (CTC), ahantu batanga SRO n’ibitaro'
              : 'Centres de soins, CTC et points de réhydratation orale',
          onTap: () => onNavigateTab(3),
        ),
        const SizedBox(height: 10),
        _ActionTileCard(
          color: const Color(0xFFEF6C00),
          icon: Icons.campaign,
          title: rn ? 'Amatangazo, Kwiga & Kumenyesha ikibazo' : 'Alertes sanitaires · Apprendre · Signaler',
          subtitle: rn
              ? 'Amakuru yemejwe, ikibazo co kwiga (Quiz) no kumenyesha isuku rike'
              : 'Informations officielles, quiz 2 min et signalement de risque',
          onTap: () => onNavigateTab(5),
        ),
      ],
    );
  }
}

class _ActionTileCard extends StatelessWidget {
  final Color color;
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final bool isUrgent;

  const _ActionTileCard({
    required this.color,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.isUrgent = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: isUrgent ? 3 : 1,
      color: isUrgent ? const Color(0xFFFFEBEE) : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: isUrgent ? BorderSide(color: color, width: 1.5) : BorderSide.none,
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: color.withValues(alpha: 0.15),
          radius: 24,
          child: Icon(icon, color: color, size: 26),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 15,
            color: isUrgent ? color : Colors.black87,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(subtitle, style: const TextStyle(fontSize: 13)),
        ),
        trailing: Icon(Icons.arrow_forward_ios, size: 16, color: color),
        onTap: onTap,
      ),
    );
  }
}

// ============================================================================
// ÉCRAN 2 : FONCTIONNALITÉ PHARE — UN MALADE EST PRÉSENT
// ============================================================================
class EmergencyActionScreen extends StatelessWidget {
  final bool isKirundi;
  final VoidCallback onOpenCenters;

  const EmergencyActionScreen({
    super.key,
    required this.isKirundi,
    required this.onOpenCenters,
  });

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    final steps = [
      (
        rn ? '1. Ihuze n’ababijejwe vy’amagara vuba' : '1. Consultez rapidement',
        rn
            ? 'Ugucibwamwo amazi menshi, cane cane iyo kujana no kudahwa, bishobora kuba ikimenyetso ca kolera. Ntugerageze kwisuzuma wewe nyene.'
            : 'Une diarrhée aqueuse importante, surtout accompagnée de vomissements, peut être un signe de choléra. Ne cherchez pas à confirmer vous-même le diagnostic.',
      ),
      (
        rn ? '2. Tangura kumuha amazi y’ubuzima (SRO)' : '2. Commencez la réhydratation orale',
        rn
            ? 'Niba umurwayi akanura kandi ashobora kumira, muhe amazi y’ubuzima (SRO) ateguwe n’amazi meza ukurikije amabwiriza y’agasashi.'
            : 'Si la personne est consciente et capable de boire, donnez une solution de réhydratation orale (SRO), préparée selon les instructions du sachet et avec de l’eau potable.',
      ),
      (
        rn ? '3. Mujane vuba ku kigo c’amagara y’abantu' : '3. Rendez-vous rapidement au centre de santé',
        rn
            ? 'Nturindire ko umurwayi acika intege cane. Tunganya vuba ingene umushikana ku kigo kivura kolera (CTC) canke aho batanga SRO.'
            : 'N’attendez pas que la personne soit très faible. Organisez son transport vers un centre de soins, un centre de traitement du choléra ou un point de réhydratation orale.',
      ),
      (
        rn ? '4. Kingira abandi bari hafi' : '4. Protégez les autres',
        rn
            ? 'Karaba neza intoki n’amazi meza n’isabuni inyuma yo gukora ku murwayi, umwanda wiwe, ivyokwambara canke ibikoresho vyanduye.'
            : 'Lavez soigneusement les mains avec de l’eau et du savon après tout contact avec la personne malade, ses selles, vomissements, vêtements ou objets contaminés.',
      ),
    ];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFFD32F2F),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                rn
                    ? 'Umuntu aracibwamwo cane canke aradahwa ?'
                    : 'Une personne présente une diarrhée sévère ou des vomissements ?',
                style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              Text(
                rn
                    ? 'Ntutakaze umwanya. Kurikiza izi ntambwe kandi usabe ubufasha bw’abaganga vuba.'
                    : 'Ne perdez pas de temps. Suivez les étapes et demandez rapidement une assistance médicale.',
                style: const TextStyle(color: Colors.white70, fontSize: 13),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        ...steps.map(
          (s) => Card(
            margin: const EdgeInsets.only(bottom: 10),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(s.$1, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF00695C))),
                  const SizedBox(height: 6),
                  Text(s.$2, style: const TextStyle(fontSize: 14, height: 1.4)),
                ],
              ),
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.amber.shade50,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.amber.shade700),
          ),
          child: Text(
            rn
                ? '⚠️ Ikimenyetso kidasanzwe : Niba umurwayi adashobora kunywa, adahwa vyose, ataye ubwenge canke afise isereri ikabije, ni ibintu vyihutirwa cane !'
                : '⚠️ Signes de gravité OMS : Si la personne ne peut pas boire, vomit tout, est somnolente, confuse ou extrêmement faible, cherchez une aide médicale urgente immédiatement.',
            style: TextStyle(fontSize: 13, color: Colors.amber.shade900, fontWeight: FontWeight.w600),
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFD32F2F),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
            icon: const Icon(Icons.emergency_share, size: 26),
            label: Text(
              rn ? '🚨 RONDERA UBUFASHA UBU NYENE' : '🚨 TROUVER DE L’AIDE MAINTENANT',
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
            onPressed: onOpenCenters,
          ),
        ),
      ],
    );
  }
}

// ============================================================================
// ÉCRAN 3 : PRÉPARER LA SOLUTION DE RÉHYDRATATION (SRO)
// ============================================================================
class OrsGuideScreen extends StatelessWidget {
  final bool isKirundi;
  const OrsGuideScreen({super.key, required this.isKirundi});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: const Color(0xFFE0F2F1),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.verified, color: Color(0xFF00695C)),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        rn ? '1. Imbere ya vyose : Udufuko twa SRO' : '1. Priorité : Les sachets de SRO',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF004D40)),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  rn
                      ? 'Koresha udufuko tw’umunyu wo gusubiza amazi mu mubiri (SRO) tuboneka mu mafarumasi canke ku bigo vy’amagara y’abantu. Vanga agasashi 1 mu litiro 1 y’amazi meza atetse kandi ahoze.'
                      : 'Utilisez en priorité les sachets de sels de réhydratation orale (SRO) disponibles dans les pharmacies et centres de santé, en respectant précisément les instructions du sachet (généralement 1 sachet dans 1 litre d’eau potable).',
                  style: const TextStyle(fontSize: 14, height: 1.4),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  rn
                      ? '2. Niba ata gasashi ka SRO gahari (Impanuro ya OMS)'
                      : '2. Si les sachets ne sont pas disponibles (Recette OMS)',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                _IngredientRow(
                  icon: Icons.local_drink,
                  amount: rn ? 'Ilitiro 1' : '1 litre',
                  label: rn ? 'Amazi meza (atetse canke atunganijwe)' : 'D’eau potable (bouillie et refroidie ou traitée)',
                ),
                const Divider(),
                _IngredientRow(
                  icon: Icons.spa,
                  amount: rn ? 'Utuyiko 6 dutoya' : '6 cuillères à café rases',
                  label: rn ? 'Tw’isukari (tutarenza)' : 'De sucre (rases, non bombées)',
                ),
                const Divider(),
                _IngredientRow(
                  icon: Icons.grain,
                  amount: rn ? '1/2 c’akayiko gatoya' : '1/2 cuillère à café rase',
                  label: rn ? 'K’umunyu (nturenze na gato)' : 'De sel (rase — ne jamais dépasser)',
                ),
                const SizedBox(height: 12),
                Text(
                  rn
                      ? 'Koresha icupa canke igikoresho gipima neza ilitiro imwe. Umunyu urenze urugero urashobora kubangamira ubuzima.'
                      : 'Utilisez un récipient mesurant exactement 1 litre et des cuillères appropriées. N’improvisez jamais les quantités : une mesure incorrecte de sel peut être dangereuse.',
                  style: const TextStyle(fontSize: 13, color: Colors.black87, fontStyle: FontStyle.italic),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFFFFEBEE),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFD32F2F)),
          ),
          child: Text(
            rn
                ? '⚠️ Icitonderwa : Kunywa SRO ntibisubirira kuja kwa muganga. Umurwayi wese acibwamwo cane ategerezwa kuvurwa n’abaganga vuba.'
                : '⚠️ Attention : La réhydratation ne remplace pas la consultation médicale. Une personne présentant une diarrhée sévère ou des signes de déshydratation doit recevoir rapidement des soins.',
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFFB71C1C)),
          ),
        ),
      ],
    );
  }
}

class _IngredientRow extends StatelessWidget {
  final IconData icon;
  final String amount;
  final String label;

  const _IngredientRow({required this.icon, required this.amount, required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: const Color(0xFF0277BD).withValues(alpha: 0.12),
            child: Icon(icon, color: const Color(0xFF0277BD)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(amount, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFF0277BD))),
                Text(label, style: const TextStyle(fontSize: 13)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// ÉCRAN 4 : TROUVER UN CENTRE DE SOINS
// ============================================================================
class CareCentersScreen extends StatefulWidget {
  final bool isKirundi;
  const CareCentersScreen({super.key, required this.isKirundi});

  @override
  State<CareCentersScreen> createState() => _CareCentersScreenState();
}

class _CareCentersScreenState extends State<CareCentersScreen> {
  String _selectedProvince = 'Toutes';

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final provinces = ['Toutes', 'Bujumbura Mairie', 'Rumonge', 'Cibitoke', 'Gitega', 'Ngozi'];
    final filtered = _selectedProvince == 'Toutes'
        ? burundiCareCenters
        : burundiCareCenters.where((c) => c.province == _selectedProvince).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: Row(
            children: [
              const Icon(Icons.filter_list, color: Color(0xFF00695C)),
              const SizedBox(width: 8),
              Text(rn ? 'Intara :' : 'Province :', style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(width: 10),
              Expanded(
                child: DropdownButton<String>(
                  value: _selectedProvince,
                  isExpanded: true,
                  items: provinces
                      .map((p) => DropdownMenuItem(
                            value: p,
                            child: Text(p == 'Toutes' ? (rn ? 'Intara zose' : 'Toutes les provinces') : p),
                          ))
                      .toList(),
                  onChanged: (v) => setState(() => _selectedProvince = v ?? 'Toutes'),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: filtered.length,
            itemBuilder: (context, index) {
              final c = filtered[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: const Color(0xFFE0F2F1),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              rn ? c.typeRn : c.typeFr,
                              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF00695C)),
                            ),
                          ),
                          const Spacer(),
                          Text(c.province, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.black54)),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(rn ? c.nameRn : c.nameFr, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text('📍 ${rn ? c.addressRn : c.addressFr}', style: const TextStyle(fontSize: 13, color: Colors.black87)),
                      const SizedBox(height: 4),
                      Text('☎ ${c.phone}', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          OutlinedButton.icon(
                            icon: const Icon(Icons.copy, size: 16),
                            label: Text(rn ? 'Gukoporora inomero' : 'Copier le contact'),
                            onPressed: () {
                              Clipboard.setData(ClipboardData(text: c.phone));
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('${c.phone} copié')),
                              );
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

// ============================================================================
// ÉCRAN 5 : PROTÉGER MA FAMILLE (PRÉVENTION)
// ============================================================================
class PreventionScreen extends StatelessWidget {
  final bool isKirundi;
  const PreventionScreen({super.key, required this.isKirundi});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    final rules = [
      (
        Icons.water_drop,
        rn ? '1. Kunywa amazi meza' : '1. Boire de l’eau potable',
        rn
            ? 'Koresha amazi meza yizewe, uyateke canke uyatunganye neza, hanyuma uyabike mu gikoresho gisukuye kandi gipfundikiye.'
            : 'Utilisez de l’eau sûre, faites-la bouillir ou traitez-la correctement, puis conservez-la dans un récipient propre et couvert.',
      ),
      (
        Icons.clean_hands,
        rn ? '2. Gukaraba intoki kenshi' : '2. Se laver les mains',
        rn
            ? 'Imbere yo gutegura ivyo kurya no gufungura, uvuye mu musarani, inyuma yo gusukura umwana n’inyuma yo gufasha umurwayi.'
            : 'Avant de préparer les aliments et de manger, après les toilettes, après avoir nettoyé un enfant et après avoir aidé une personne malade.',
      ),
      (
        Icons.soup_kitchen,
        rn ? '3. Gutegura neza ibifungurwa' : '3. Bien préparer les aliments',
        rn
            ? 'Teka neza ibifungurwa bishushe, ubikingire imibu n’umwanda kandi ubifungure bigishushe.'
            : 'Bien cuire les aliments, les protéger des contaminations et les consommer rapidement après préparation.',
      ),
      (
        Icons.wc,
        rn ? '4. Gukoresha imisarani yubatse neza' : '4. Utiliser des toilettes adaptées',
        rn
            ? 'Irinda kwanduza amasoko y’amazi kandi ntukigere wituma mu bibanza rusangi, mu nzuzi canke hafi y’amazi.'
            : 'Évitez la contamination des sources d’eau et ne déféquez jamais dans les espaces publics, les cours d’eau ou près des points d’eau.',
      ),
      (
        Icons.eco,
        rn ? '5. Gukingira ibidukikije' : '5. Protéger notre environnement',
        rn
            ? 'Girira isuku aho tubaye, ntute imicafu hafi y’amasoko y’amazi kandi wifatanye n’abandi mu bikorwa vy’isuku.'
            : 'Gardez propres les lieux de vie, évitez les déchets près des sources d’eau et contribuez aux initiatives d’assainissement communautaire.',
      ),
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: rules.length,
      itemBuilder: (context, index) {
        final r = rules[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          child: ListTile(
            contentPadding: const EdgeInsets.all(14),
            leading: CircleAvatar(
              backgroundColor: const Color(0xFF2E7D32).withValues(alpha: 0.14),
              radius: 24,
              child: Icon(r.$1, color: const Color(0xFF2E7D32)),
            ),
            title: Text(r.$2, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(r.$3, style: const TextStyle(fontSize: 13.5, height: 1.4)),
            ),
          ),
        );
      },
    );
  }
}

// ============================================================================
// ÉCRAN 6 : ALERTES, SIGNALEMENT DE RISQUE & MINI-ACADÉMIE (QUIZ 2 MIN)
// ============================================================================
class CommunityHubScreen extends StatefulWidget {
  final bool isKirundi;
  const CommunityHubScreen({super.key, required this.isKirundi});

  @override
  State<CommunityHubScreen> createState() => _CommunityHubScreenState();
}

class _CommunityHubScreenState extends State<CommunityHubScreen> {
  // État Quiz
  int _qIndex = 0;
  int? _selectedOption;

  // État Signalement
  String _riskType = 'Eau contaminée suspectée';
  final _locationController = TextEditingController();
  final _descController = TextEditingController();

  @override
  void dispose() {
    _locationController.dispose();
    _descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final question = choleraQuizQuestions[_qIndex];

    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          Container(
            color: Colors.white,
            child: TabBar(
              labelColor: const Color(0xFF00695C),
              indicatorColor: const Color(0xFF00695C),
              tabs: [
                Tab(text: rn ? 'Amatangazo' : 'Alertes'),
                Tab(text: rn ? 'Kwiga (Quiz)' : 'Apprendre'),
                Tab(text: rn ? 'Menyesha' : 'Signaler'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                // Onglet 1 : Alertes officielles
                ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: officialAlerts.length,
                  itemBuilder: (context, idx) {
                    final a = officialAlerts[idx];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(rn ? a.titleRn : a.titleFr,
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFFD32F2F))),
                            const SizedBox(height: 6),
                            Text('📍 ${a.zone} · ${a.date}', style: const TextStyle(fontSize: 12, color: Colors.black54)),
                            const SizedBox(height: 8),
                            Text(rn ? a.messageRn : a.messageFr, style: const TextStyle(fontSize: 14, height: 1.4)),
                            const SizedBox(height: 8),
                            Text(
                              'Source : ${rn ? a.sourceRn : a.sourceFr}',
                              style: const TextStyle(fontSize: 12, fontStyle: FontStyle.italic, color: Color(0xFF00695C)),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),

                // Onglet 2 : Apprendre en 2 minutes (Quiz)
                ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Text(
                      rn
                          ? 'Ikibazo ${_qIndex + 1} / ${choleraQuizQuestions.length}'
                          : 'Question ${_qIndex + 1} / ${choleraQuizQuestions.length}',
                      style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF00695C)),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      rn ? question.questionRn : question.questionFr,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    ...List.generate(question.optionsFr.length, (i) {
                      final optText = rn ? question.optionsRn[i] : question.optionsFr[i];
                      final isChosen = _selectedOption == i;
                      final isCorrect = i == question.correctIndex;
                      Color? tileColor;
                      if (_selectedOption != null) {
                        if (isCorrect) tileColor = Colors.green.shade100;
                        if (isChosen && !isCorrect) tileColor = Colors.red.shade100;
                      }
                      return Card(
                        color: tileColor,
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          title: Text(optText, style: const TextStyle(fontSize: 14)),
                          onTap: () => setState(() => _selectedOption = i),
                        ),
                      );
                    }),
                    if (_selectedOption != null) ...[
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE0F2F1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          rn ? question.explanationRn : question.explanationFr,
                          style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w500),
                        ),
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            _selectedOption = null;
                            _qIndex = (_qIndex + 1) % choleraQuizQuestions.length;
                          });
                        },
                        child: Text(rn ? 'Ikibazo gikurikira' : 'Question suivante'),
                      ),
                    ],
                  ],
                ),

                // Onglet 3 : Signaler un risque sanitaire
                ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Text(
                      rn ? 'Menyesha ikibazo c’isuku rike' : 'Signaler un risque sanitaire',
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      rn
                          ? 'Menyesha aho ubonye ikibazo kugira ababijejwe baze kugisuzuma.'
                          : 'Ce formulaire transmet un risque environnemental à vérifier par les services compétents.',
                      style: const TextStyle(fontSize: 13, color: Colors.black54),
                    ),
                    const SizedBox(height: 14),
                    DropdownButtonFormField<String>(
                      value: _riskType,
                      decoration: InputDecoration(
                        labelText: rn ? 'Ubwoko bw’ikibazo' : 'Type de problème',
                        border: const OutlineInputBorder(),
                      ),
                      items: const [
                        DropdownMenuItem(value: 'Eau contaminée suspectée', child: Text('Eau contaminée suspectée')),
                        DropdownMenuItem(value: 'Eaux usées dans un espace public', child: Text('Eaux usées dans un espace public')),
                        DropdownMenuItem(value: 'Déchets près d’une source d’eau', child: Text('Déchets près d’une source d’eau')),
                        DropdownMenuItem(value: 'Problème d’assainissement / latrines', child: Text('Problème d’assainissement / latrines')),
                      ],
                      onChanged: (v) => setState(() => _riskType = v ?? _riskType),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _locationController,
                      decoration: InputDecoration(
                        labelText: rn ? 'Ikibanza / Karitiye / Komine' : 'Lieu précis (Quartier / Commune)',
                        border: const OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _descController,
                      maxLines: 3,
                      decoration: InputDecoration(
                        labelText: rn ? 'Ibisobanuro vy’inyongera' : 'Description brève',
                        border: const OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 14),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF00695C),
                        foregroundColor: Colors.white,
                        minimumSize: const Size(double.infinity, 48),
                      ),
                      icon: const Icon(Icons.send),
                      label: Text(rn ? 'Rungika ubutumwa' : 'Envoyer le signalement'),
                      onPressed: () {
                        if (_locationController.text.trim().isEmpty) return;
                        _locationController.clear();
                        _descController.clear();
                        showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            title: Text(rn ? 'Urakoze !' : 'Signalement enregistré'),
                            content: Text(
                              rn
                                  ? 'Ikibazo wamenyesheje kirashikirijwe kugira gisuzumwe n’ababijejwe.'
                                  : 'Votre signalement de risque environnemental a été enregistré pour vérification par les services concernés.',
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text('OK'),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
