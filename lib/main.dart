import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const DearStrangerWebsite());
}

class WebColors {
  static const Color paperCream = Color(0xFFFBF5E9);
  static const Color warmBeige = Color(0xFFF3E6D1);
  static const Color diaryBrown = Color(0xFF76513B);
  static const Color inkBrown = Color(0xFF493629);
  static const Color mutedTerracotta = Color(0xFFB56E65);
  static const Color softTaupe = Color(0xFF8C715A);
  static const Color paperBorder = Color(0xFFE5D5C1);
  static const Color polaroidFrame = Color(0xFFFFFDF9);
  static const Color waxSealRed = Color(0xFF9E473F);
}

class DearStrangerWebsite extends StatelessWidget {
  const DearStrangerWebsite({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dear Stranger — Private Digital Slam Book & Diary',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: WebColors.paperCream,
        colorScheme: ColorScheme.fromSeed(
          seedColor: WebColors.diaryBrown,
          surface: WebColors.paperCream,
        ),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (_) => const LandingPage(),
        '/privacy-policy': (_) => const LegalPage(
              title: 'Privacy Policy',
              body: _LandingPageState.privacyPolicyText,
            ),
        '/terms-and-conditions': (_) => const LegalPage(
              title: 'Terms & Conditions',
              body: _LandingPageState.termsText,
            ),
      },
    );
  }
}

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> with TickerProviderStateMixin {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _homeKey = GlobalKey();
  final GlobalKey _whyKey = GlobalKey();
  final GlobalKey _featuresKey = GlobalKey();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _legalKey = GlobalKey();

  late final AnimationController _heroController;
  late final Animation<double> _heroFade;
  late final Animation<Offset> _heroSlide;
  late final AnimationController _floatController;
  late final Animation<double> _floatOffset;

  @override
  void initState() {
    super.initState();
    _heroController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _heroFade = CurvedAnimation(
      parent: _heroController,
      curve: Curves.easeOutCubic,
    );
    _heroSlide = Tween<Offset>(
      begin: const Offset(0, 0.06),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _heroController,
      curve: Curves.easeOutCubic,
    ));

    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3200),
    )..repeat(reverse: true);
    _floatOffset = Tween<double>(begin: -7.0, end: 7.0).animate(
      CurvedAnimation(parent: _floatController, curve: Curves.easeInOutSine),
    );

    _heroController.forward();
  }

  @override
  void dispose() {
    _heroController.dispose();
    _floatController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollTo(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 550),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  static final Uri _playStoreUri = Uri.parse(
    'https://play.google.com/store/apps/details?id=com.syedafsal.dearstranger',
  );

  Future<void> _openPlayStore() async {
    await launchUrl(_playStoreUri, mode: LaunchMode.externalApplication);
  }

  void _openPrivacyPage(BuildContext context) {
    Navigator.pushNamed(context, '/privacy-policy');
  }

  void _openTermsPage(BuildContext context) {
    Navigator.pushNamed(context, '/terms-and-conditions');
  }

  static const String privacyPolicyText =
      'Effective Date: November 12, 2026\n'
      'Developer: Syed Mohamed Afsal N\n'
      'Contact: afsalsyedmohamed@gmail.com\n\n'
      '1. No Cloud Collection\n'
      'Dear Stranger does not operate any remote servers, user accounts, cloud databases, analytics trackers, or advertising SDKs. Every diary entry, signature, owner profile card, and Polaroid photograph stays strictly on your device in local storage.\n\n'
      '2. Offline QR Pass & Bluetooth Transfers\n'
      'Nearby transfers between a Guest Writer and Diary Owner happen completely offline over Bluetooth Low Energy using end-to-end encryption (X25519 ECDH + HKDF-SHA256 + AES-256-GCM). Temporary session keys exist only in active memory and are cleared when the session closes.\n\n'
      '3. Device Permissions\n'
      '• Camera: Used only to capture Polaroid photos or scan Dear Stranger QR passes.\n'
      '• Photo Library: Used only when you attach an existing photo to your diary.\n'
      '• Bluetooth / Nearby Devices: Used strictly for offline QR memory transfers.\n'
      '• Biometrics (Face ID / Fingerprint): Handled by your OS to lock your diary; Dear Stranger never accesses or stores biometric data.\n\n'
      '4. Data Deletion\n'
      'You can delete individual entries or clear all memories anytime inside the app, or uninstall the app to remove all local data.';

  static const String termsText =
      'Effective Date: November 12, 2026\n'
      'Developer: Syed Mohamed Afsal N\n'
      'Contact: afsalsyedmohamed@gmail.com\n\n'
      '1. Acceptance of Terms\n'
      'By downloading or using Dear Stranger, you agree to these Terms & Conditions.\n\n'
      '2. Personal & Respectful Use\n'
      'Dear Stranger is a private digital slam book and memory diary. You are solely responsible for the notes, photographs, and content you write or collect on your device. Please respect the privacy and consent of people you invite to sign your diary.\n\n'
      '3. Local Storage & Backups\n'
      'Because Dear Stranger is 100% offline-first with no cloud servers, we do not store copies of your diary. Uninstalling the app or clearing app data permanently removes your local memories.\n\n'
      '4. Intellectual Property\n'
      'The Dear Stranger name, design, and application code belong to Syed Mohamed Afsal. Your personal diary entries and photos remain 100% yours.\n\n'
      '5. Disclaimer\n'
      'The app is provided "as is" without warranties of any kind. For support or questions, contact afsalsyedmohamed@gmail.com.';

  void _showStoreDialog(BuildContext context, String platform) {
    final isPlay = platform == 'Google Play';
    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: WebColors.paperCream,
        insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: WebColors.paperBorder, width: 1.2),
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Vintage Header Strip
              Container(
                padding: const EdgeInsets.fromLTRB(22, 18, 14, 16),
                decoration: const BoxDecoration(
                  color: WebColors.warmBeige,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(19)),
                  border: Border(
                    bottom: BorderSide(color: WebColors.paperBorder, width: 1),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: WebColors.paperCream,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: WebColors.paperBorder),
                      ),
                      child: Icon(
                        isPlay ? Icons.android_rounded : Icons.apple_rounded,
                        color: WebColors.diaryBrown,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Dear Stranger on $platform',
                            style: const TextStyle(
                              fontFamily: 'PlayfairDisplay',
                              fontSize: 21,
                              fontWeight: FontWeight.w700,
                              color: WebColors.inkBrown,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            isPlay
                                ? 'Closed Testing • Early Access'
                                : 'TestFlight • Coming Soon',
                            style: const TextStyle(
                              fontFamily: 'Lora',
                              fontSize: 12.5,
                              color: WebColors.softTaupe,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(ctx),
                      icon: const Icon(
                        Icons.close_rounded,
                        color: WebColors.inkBrown,
                      ),
                    ),
                  ],
                ),
              ),

              // Body
              Padding(
                padding: const EdgeInsets.all(22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: WebColors.polaroidFrame,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: WebColors.paperBorder),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            isPlay
                                ? 'Dear Stranger is currently in Closed Testing on Google Play!'
                                : 'Dear Stranger for iOS is coming to the App Store soon!',
                            style: const TextStyle(
                              fontFamily: 'PlayfairDisplay',
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                              color: WebColors.inkBrown,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            isPlay
                                ? 'Send your Google Play Gmail address to get added to the tester list and try the app early.'
                                : 'Send your Apple ID email to join our upcoming TestFlight beta.',
                            style: const TextStyle(
                              fontFamily: 'Lora',
                              fontSize: 14.5,
                              height: 1.6,
                              color: WebColors.softTaupe,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: WebColors.warmBeige.withValues(alpha: 0.7),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: WebColors.paperBorder),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.mail_outline_rounded,
                                  size: 16,
                                  color: WebColors.diaryBrown,
                                ),
                                const SizedBox(width: 8),
                                const Expanded(
                                  child: SelectableText(
                                    'afsalsyedmohamed@gmail.com',
                                    style: TextStyle(
                                      fontFamily: 'Lora',
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w700,
                                      color: WebColors.inkBrown,
                                    ),
                                  ),
                                ),
                                TextButton.icon(
                                  onPressed: () {
                                    Clipboard.setData(
                                      const ClipboardData(
                                        text: 'afsalsyedmohamed@gmail.com',
                                      ),
                                    );
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text('Email copied to clipboard'),
                                        duration: Duration(seconds: 2),
                                      ),
                                    );
                                  },
                                  icon: const Icon(Icons.copy_rounded, size: 14),
                                  label: const Text('Copy'),
                                  style: TextButton.styleFrom(
                                    foregroundColor: WebColors.diaryBrown,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Footer
              Container(
                padding: const EdgeInsets.fromLTRB(22, 12, 22, 14),
                decoration: const BoxDecoration(
                  color: WebColors.warmBeige,
                  borderRadius:
                      BorderRadius.vertical(bottom: Radius.circular(19)),
                  border: Border(
                    top: BorderSide(color: WebColors.paperBorder, width: 1),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    ElevatedButton(
                      onPressed: () => Navigator.pop(ctx),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: WebColors.diaryBrown,
                        foregroundColor: WebColors.paperCream,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 22,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        'Close',
                        style: TextStyle(
                          fontFamily: 'Lora',
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 820;

    return Scaffold(
      backgroundColor: WebColors.paperCream,
      body: CustomPaint(
        painter: _VintageBackgroundPainter(),
        child: Column(
          children: [
            _buildNavBar(isMobile),
            Expanded(
              child: SingleChildScrollView(
                controller: _scrollController,
                child: Column(
                  children: [
                    _SpatialScrollSection(
                      scrollController: _scrollController,
                      child: _buildHeroSection(isMobile),
                    ),
                    _SpatialScrollSection(
                      scrollController: _scrollController,
                      child: _buildWhySection(isMobile),
                    ),
                    _SpatialScrollSection(
                      scrollController: _scrollController,
                      child: _buildFeaturesSection(isMobile),
                    ),
                    _SpatialScrollSection(
                      scrollController: _scrollController,
                      child: _buildAboutSection(isMobile),
                    ),
                    _SpatialScrollSection(
                      scrollController: _scrollController,
                      child: _buildLegalSection(isMobile),
                    ),
                    _buildFooter(isMobile),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavBar(bool isMobile) {
    return Container(
      decoration: const BoxDecoration(
        color: WebColors.paperCream,
        border: Border(
          bottom: BorderSide(color: WebColors.paperBorder, width: 1),
        ),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 56,
        vertical: 14,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1180),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  'assets/images/app_store_icon_1024x1024.png',
                  width: 38,
                  height: 38,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'Dear Stranger',
                style: TextStyle(
                  fontFamily: 'PlayfairDisplay',
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: WebColors.inkBrown,
                ),
              ),
              const Spacer(),
              if (!isMobile) ...[
                _navLink('Home', () => _scrollTo(_homeKey)),
                const SizedBox(width: 28),
                _navLink('Why Dear Stranger', () => _scrollTo(_whyKey)),
                const SizedBox(width: 28),
                _navLink('Features', () => _scrollTo(_featuresKey)),
                const SizedBox(width: 28),
                _navLink('About', () => _scrollTo(_aboutKey)),
                const SizedBox(width: 24),
                _navLink('Privacy & Terms', () => _scrollTo(_legalKey)),
                const SizedBox(width: 24),
                ElevatedButton(
                  onPressed: _openPlayStore,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: WebColors.diaryBrown,
                    foregroundColor: WebColors.paperCream,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'Get the App',
                    style: TextStyle(
                      fontFamily: 'Lora',
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                    ),
                  ),
                ),
              ] else
                PopupMenuButton<String>(
                  icon: const Icon(Icons.menu_rounded, color: WebColors.inkBrown),
                  color: WebColors.paperCream,
                  onSelected: (val) {
                    if (val == 'home') _scrollTo(_homeKey);
                    if (val == 'why') _scrollTo(_whyKey);
                    if (val == 'features') _scrollTo(_featuresKey);
                    if (val == 'about') _scrollTo(_aboutKey);
                    if (val == 'legal') _scrollTo(_legalKey);
                  },
                  itemBuilder: (_) => const [
                    PopupMenuItem(value: 'home', child: Text('Home')),
                    PopupMenuItem(value: 'why', child: Text('Why Dear Stranger')),
                    PopupMenuItem(value: 'features', child: Text('Features')),
                    PopupMenuItem(value: 'about', child: Text('About')),
                    PopupMenuItem(value: 'legal', child: Text('Privacy & Terms')),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navLink(String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        child: Text(
          label,
          style: const TextStyle(
            fontFamily: 'Lora',
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: WebColors.inkBrown,
          ),
        ),
      ),
    );
  }

  Widget _buildHeroSection(bool isMobile) {
    return Container(
      key: _homeKey,
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 56,
        vertical: isMobile ? 42 : 72,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1180),
          child: isMobile
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    _heroTextContent(isMobile),
                    const SizedBox(height: 40),
                    _heroMockup(isMobile),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(flex: 6, child: _heroTextContent(isMobile)),
                    const SizedBox(width: 48),
                    Expanded(flex: 5, child: _heroMockup(isMobile)),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _heroTextContent(bool isMobile) {
    final align = isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start;
    final textAlign = isMobile ? TextAlign.center : TextAlign.left;

    return FadeTransition(
      opacity: _heroFade,
      child: SlideTransition(
        position: _heroSlide,
        child: Column(
          crossAxisAlignment: align,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: WebColors.warmBeige,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: WebColors.paperBorder),
          ),
          child: const Text(
            '✦ PRIVATE DIGITAL SLAM BOOK & DIARY ✦',
            style: TextStyle(
              fontFamily: 'Lora',
              fontSize: 12,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.4,
              color: WebColors.mutedTerracotta,
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'Every stranger carries a story worth keeping.',
          textAlign: textAlign,
          style: TextStyle(
            fontFamily: 'PlayfairDisplay',
            fontSize: isMobile ? 36 : 52,
            fontWeight: FontWeight.w700,
            height: 1.15,
            color: WebColors.inkBrown,
          ),
        ),
        const SizedBox(height: 18),
        Text(
          'Talk to strangers you meet, hear their point of view on life and love, or ask for a piece of advice — preserved forever on vintage ruled paper with an instant Polaroid snap.',
          textAlign: textAlign,
          style: const TextStyle(
            fontFamily: 'Lora',
            fontSize: 17,
            height: 1.65,
            color: WebColors.softTaupe,
          ),
        ),
        const SizedBox(height: 14),
        Text(
          '“No physical diary needed. 100% offline & private.”',
          textAlign: textAlign,
          style: const TextStyle(
            fontFamily: 'Caveat',
            fontSize: 26,
            fontWeight: FontWeight.w600,
            color: WebColors.diaryBrown,
          ),
        ),
        const SizedBox(height: 28),
        Wrap(
          spacing: 14,
          runSpacing: 12,
          alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
          children: [
            ElevatedButton.icon(
              onPressed: _openPlayStore,
              icon: const Icon(Icons.android_rounded, size: 20),
              label: const Text('Get it on Google Play'),
              style: ElevatedButton.styleFrom(
                backgroundColor: WebColors.diaryBrown,
                foregroundColor: WebColors.paperCream,
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                textStyle: const TextStyle(
                  fontFamily: 'Lora',
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                ),
              ),
            ),
            OutlinedButton.icon(
              onPressed: () => _showStoreDialog(context, 'App Store'),
              icon: const Icon(Icons.apple_rounded, size: 22),
              label: const Text('App Store (Coming Soon)'),
              style: OutlinedButton.styleFrom(
                foregroundColor: WebColors.inkBrown,
                side: const BorderSide(color: WebColors.diaryBrown, width: 1.3),
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                textStyle: const TextStyle(
                  fontFamily: 'Lora',
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                ),
              ),
            ),
          ],
        ),
      ],
        ),
      ),
    );
  }

  Widget _heroMockup(bool isMobile) {
    return FadeTransition(
      opacity: _heroFade,
      child: ScaleTransition(
        scale: Tween<double>(begin: 0.90, end: 1.0).animate(_heroFade),
        child: AnimatedBuilder(
          animation: _floatOffset,
          builder: (context, child) {
            return Transform.translate(
              offset: Offset(0, _floatOffset.value),
              child: child,
            );
          },
          child: _Interactive3DCard(
            maxTilt: 0.08,
            baseRotateY: 0.0,
            baseRotateX: 0.0,
            child: Container(
              constraints: BoxConstraints(maxWidth: isMobile ? 320 : 390),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x33493629),
                    blurRadius: 44,
                    offset: Offset(12, 24),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(28),
                child: Image.asset(
                  'assets/images/playstore_1_home.png',
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWhySection(bool isMobile) {
    return Container(
      key: _whyKey,
      width: double.infinity,
      color: WebColors.warmBeige.withValues(alpha: 0.55),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 56,
        vertical: 72,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1180),
          child: Column(
            children: [
              const Text(
                'Why Dear Stranger?',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'PlayfairDisplay',
                  fontSize: 38,
                  fontWeight: FontWeight.w700,
                  color: WebColors.inkBrown,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Bringing back the warmth of handwritten slam books in a fast-paced digital world.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Lora',
                  fontSize: 16,
                  color: WebColors.softTaupe,
                ),
              ),
              const SizedBox(height: 44),
              Wrap(
                spacing: 24,
                runSpacing: 24,
                alignment: WrapAlignment.center,
                children: const [
                  _WhyCard(
                    number: '01',
                    icon: Icons.favorite_outline_rounded,
                    title: 'Real Human Perspectives',
                    description:
                        'Whether on a train, in a cafe, or traveling, ask someone you meet for their view on life, love, or a piece of advice.',
                    handwrittenNote: 'Ask, listen, remember.',
                  ),
                  _WhyCard(
                    number: '02',
                    icon: Icons.menu_book_rounded,
                    title: 'No Physical Diary Needed',
                    description:
                        'Carry your slam book everywhere on your phone with realistic page-flipping, ruled parchment, and Polaroid snaps.',
                    handwrittenNote: 'Always in your pocket.',
                  ),
                  _WhyCard(
                    number: '03',
                    icon: Icons.lock_outline_rounded,
                    title: '100% Offline & Private',
                    description:
                        'Zero cloud servers, zero ads, and zero tracking. Your memories stay encrypted on your device with biometric lock.',
                    handwrittenNote: 'Your secrets stay yours.',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeaturesSection(bool isMobile) {
    return Container(
      key: _featuresKey,
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 56,
        vertical: 72,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1180),
          child: Column(
            children: [
              const Text(
                'Inside Your Slam Book',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'PlayfairDisplay',
                  fontSize: 38,
                  fontWeight: FontWeight.w700,
                  color: WebColors.inkBrown,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Designed to feel like ink on warm vintage paper.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Lora',
                  fontSize: 16,
                  color: WebColors.softTaupe,
                ),
              ),
              const SizedBox(height: 44),
              Wrap(
                spacing: 28,
                runSpacing: 32,
                alignment: WrapAlignment.center,
                children: const [
                  _ShowcaseCard(
                    imagePath: 'assets/images/playstore_2_slam_book_cover.png',
                    title: 'Personal Front Page',
                    caption: 'Your Polaroid, bio, favorite song & life motto.',
                  ),
                  _ShowcaseCard(
                    imagePath: 'assets/images/playstore_3_diary_pages.png',
                    title: 'Page-Flip Memories',
                    caption: 'Handwritten fonts on nostalgic ruled parchment.',
                  ),
                  _ShowcaseCard(
                    imagePath: 'assets/images/playstore_5_qr_pass.png',
                    title: 'Offline Encrypted QR',
                    caption: 'Let strangers sign your diary with zero internet.',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAboutSection(bool isMobile) {
    return Container(
      key: _aboutKey,
      width: double.infinity,
      color: WebColors.warmBeige.withValues(alpha: 0.55),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Decorative background travel & memory motifs
          Positioned(
            top: 28,
            left: isMobile ? 16 : 64,
            child: Transform.rotate(
              angle: -0.18,
              child: Icon(
                Icons.train_outlined,
                size: isMobile ? 54 : 84,
                color: WebColors.diaryBrown.withValues(alpha: 0.10),
              ),
            ),
          ),
          Positioned(
            bottom: 34,
            left: isMobile ? 24 : 90,
            child: Transform.rotate(
              angle: 0.15,
              child: Icon(
                Icons.local_cafe_outlined,
                size: isMobile ? 48 : 72,
                color: WebColors.mutedTerracotta.withValues(alpha: 0.12),
              ),
            ),
          ),
          Positioned(
            top: 38,
            right: isMobile ? 20 : 80,
            child: Transform.rotate(
              angle: 0.22,
              child: Icon(
                Icons.photo_camera_outlined,
                size: isMobile ? 52 : 78,
                color: WebColors.diaryBrown.withValues(alpha: 0.10),
              ),
            ),
          ),
          Positioned(
            bottom: 28,
            right: isMobile ? 18 : 68,
            child: Transform.rotate(
              angle: -0.14,
              child: Icon(
                Icons.explore_outlined,
                size: isMobile ? 56 : 86,
                color: WebColors.mutedTerracotta.withValues(alpha: 0.11),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 24 : 56,
              vertical: 72,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 860),
                child: _Interactive3DCard(
                  maxTilt: 0.06,
                  child: Container(
                    padding: EdgeInsets.all(isMobile ? 24 : 42),
            decoration: BoxDecoration(
              color: WebColors.polaroidFrame,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: WebColors.paperBorder, width: 1.2),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x14493629),
                  blurRadius: 24,
                  offset: Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  '✦ STORY & VISION ✦',
                  style: TextStyle(
                    fontFamily: 'Lora',
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.6,
                    color: WebColors.mutedTerracotta,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'About Dear Stranger',
                  style: TextStyle(
                    fontFamily: 'PlayfairDisplay',
                    fontSize: 32,
                    fontWeight: FontWeight.w700,
                    color: WebColors.inkBrown,
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  'Dear Stranger was created by Syed Mohamed Afsal with a simple dream: to preserve the raw magic of human stories in an increasingly hurried digital world.\n\n'
                  'We meet hundreds of people along our journeys — at train stations, quiet cafes, campuses, and cities far from home — yet we rarely pause to ask what life has taught them. Dear Stranger turns your phone into a timeless slam book where those fleeting encounters become lasting keepsakes.',
                  style: TextStyle(
                    fontFamily: 'Lora',
                    fontSize: 16,
                    height: 1.75,
                    color: WebColors.inkBrown,
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  '“Collect moments, not things — leave every place warmer than you found it.”',
                  style: TextStyle(
                    fontFamily: 'Caveat',
                    fontSize: 28,
                    fontWeight: FontWeight.w600,
                    color: WebColors.waxSealRed,
                  ),
                ),
              ],
            ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLegalSection(bool isMobile) {
    return Container(
      key: _legalKey,
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 56,
        vertical: 64,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1180),
          child: Column(
            children: [
              const Text(
                'Privacy Policy & Terms',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'PlayfairDisplay',
                  fontSize: 34,
                  fontWeight: FontWeight.w700,
                  color: WebColors.inkBrown,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Transparent, offline-first privacy and clear terms of use.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Lora',
                  fontSize: 16,
                  color: WebColors.softTaupe,
                ),
              ),
              const SizedBox(height: 36),
              Wrap(
                spacing: 24,
                runSpacing: 24,
                alignment: WrapAlignment.center,
                children: [
                  _buildLegalCard(
                    icon: Icons.privacy_tip_outlined,
                    title: 'Privacy Policy',
                    summary:
                        'Zero cloud servers, zero ads, and zero tracking. All diary entries, signatures, and Polaroid photos stay 100% locally on your device. Nearby QR transfers use end-to-end encryption.',
                    onReadMore: () => _openPrivacyPage(context),
                  ),
                  _buildLegalCard(
                    icon: Icons.gavel_rounded,
                    title: 'Terms & Conditions',
                    summary:
                        'Dear Stranger is a private personal slam book. You own 100% of your memories and photos. Because data is stored offline on your device, please back up important keepsakes before uninstalling.',
                    onReadMore: () => _openTermsPage(context),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLegalCard({
    required IconData icon,
    required String title,
    required String summary,
    required VoidCallback onReadMore,
  }) {
    return _HoverLiftCard(
      child: Container(
        width: 520,
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: WebColors.polaroidFrame,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: WebColors.paperBorder),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0F493629),
              blurRadius: 18,
              offset: Offset(0, 8),
            ),
          ],
        ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: WebColors.warmBeige,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: WebColors.diaryBrown, size: 22),
              ),
              const SizedBox(width: 14),
              Text(
                title,
                style: const TextStyle(
                  fontFamily: 'PlayfairDisplay',
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: WebColors.inkBrown,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            summary,
            style: const TextStyle(
              fontFamily: 'Lora',
              fontSize: 15,
              height: 1.65,
              color: WebColors.softTaupe,
            ),
          ),
          const SizedBox(height: 18),
          OutlinedButton(
            onPressed: onReadMore,
            style: OutlinedButton.styleFrom(
              foregroundColor: WebColors.diaryBrown,
              side: const BorderSide(color: WebColors.diaryBrown),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: Text(
              'Read Full $title',
              style: const TextStyle(
                fontFamily: 'Lora',
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
        ),
      ),
    );
  }

  Widget _buildFooter(bool isMobile) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 56,
        vertical: 32,
      ),
      decoration: const BoxDecoration(
        color: WebColors.paperCream,
        border: Border(
          top: BorderSide(color: WebColors.paperBorder, width: 1),
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1180),
          child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            runSpacing: 12,
            spacing: 24,
            children: [
              const Text(
                '© 2026 Dear Stranger • Built by Syed Mohamed Afsal',
                style: TextStyle(
                  fontFamily: 'Lora',
                  fontSize: 14,
                  color: WebColors.softTaupe,
                ),
              ),
              Wrap(
                spacing: 18,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  InkWell(
                    onTap: () => _openPrivacyPage(context),
                    child: const Text(
                      'Privacy Policy',
                      style: TextStyle(
                        fontFamily: 'Lora',
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: WebColors.diaryBrown,
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () => _openTermsPage(context),
                    child: const Text(
                      'Terms & Conditions',
                      style: TextStyle(
                        fontFamily: 'Lora',
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: WebColors.diaryBrown,
                      ),
                    ),
                  ),
                  const Text(
                    'afsalsyedmohamed@gmail.com',
                    style: TextStyle(
                      fontFamily: 'Lora',
                      fontSize: 14,
                      color: WebColors.softTaupe,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WhyCard extends StatelessWidget {
  final String number;
  final IconData icon;
  final String title;
  final String description;
  final String handwrittenNote;

  const _WhyCard({
    required this.number,
    required this.icon,
    required this.title,
    required this.description,
    required this.handwrittenNote,
  });

  @override
  Widget build(BuildContext context) {
    return _HoverLiftCard(
      child: Container(
        width: 340,
        constraints: const BoxConstraints(minHeight: 290),
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: WebColors.polaroidFrame,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: WebColors.paperBorder, width: 1.2),
          boxShadow: const [
            BoxShadow(
              color: Color(0x14493629),
              blurRadius: 22,
              offset: Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: WebColors.warmBeige,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: WebColors.paperBorder),
                  ),
                  child: Icon(icon, color: WebColors.diaryBrown, size: 24),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: WebColors.warmBeige.withValues(alpha: 0.7),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: WebColors.paperBorder),
                  ),
                  child: Text(
                    number,
                    style: const TextStyle(
                      fontFamily: 'PlayfairDisplay',
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: WebColors.mutedTerracotta,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              title,
              style: const TextStyle(
                fontFamily: 'PlayfairDisplay',
                fontSize: 21,
                fontWeight: FontWeight.w700,
                color: WebColors.inkBrown,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              description,
              style: const TextStyle(
                fontFamily: 'Lora',
                fontSize: 15,
                height: 1.6,
                color: WebColors.softTaupe,
              ),
            ),
            const SizedBox(height: 18),
            const Divider(color: WebColors.paperBorder, height: 1),
            const SizedBox(height: 12),
            Text(
              '“$handwrittenNote”',
              style: const TextStyle(
                fontFamily: 'Caveat',
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: WebColors.diaryBrown,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ShowcaseCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final String caption;

  const _ShowcaseCard({
    required this.imagePath,
    required this.title,
    required this.caption,
  });

  @override
  Widget build(BuildContext context) {
    return _HoverLiftCard(
      child: SizedBox(
        width: 320,
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x1F493629),
                    blurRadius: 24,
                    offset: Offset(0, 12),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(22),
                child: Image.asset(imagePath, fit: BoxFit.contain),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(
                fontFamily: 'PlayfairDisplay',
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: WebColors.inkBrown,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              caption,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: 'Lora',
                fontSize: 14,
                color: WebColors.softTaupe,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HoverLiftCard extends StatelessWidget {
  final Widget child;

  const _HoverLiftCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return _Interactive3DCard(
      maxTilt: 0.10,
      child: child,
    );
  }
}

class _Interactive3DCard extends StatefulWidget {
  final Widget child;
  final double maxTilt;
  final double baseRotateX;
  final double baseRotateY;

  const _Interactive3DCard({
    required this.child,
    this.maxTilt = 0.10,
    this.baseRotateX = 0.0,
    this.baseRotateY = 0.0,
  });

  @override
  State<_Interactive3DCard> createState() => _Interactive3DCardState();
}

class _Interactive3DCardState extends State<_Interactive3DCard> {
  double _dx = 0.0;
  double _dy = 0.0;
  bool _hovered = false;

  void _onHover(PointerEvent event) {
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return;
    final local = box.globalToLocal(event.position);
    final nx = ((local.dx / box.size.width) - 0.5) * 2.0;
    final ny = ((local.dy / box.size.height) - 0.5) * 2.0;
    setState(() {
      _dx = nx.clamp(-1.0, 1.0);
      _dy = ny.clamp(-1.0, 1.0);
      _hovered = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final rotX = widget.baseRotateX - (_hovered ? _dy * widget.maxTilt : 0.0);
    final rotY = widget.baseRotateY + (_hovered ? _dx * widget.maxTilt : 0.0);
    final scale = _hovered ? 1.03 : 1.0;

    final matrix = Matrix4.identity()
      ..setEntry(3, 2, 0.0012)
      ..rotateX(rotX)
      ..rotateY(rotY)
      ..scaleByDouble(scale, scale, 1.0, 1.0);

    return MouseRegion(
      onHover: _onHover,
      onExit: (_) => setState(() {
        _dx = 0.0;
        _dy = 0.0;
        _hovered = false;
      }),
      child: TweenAnimationBuilder<Matrix4>(
        tween: Matrix4Tween(begin: matrix, end: matrix),
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOutCubic,
        builder: (context, m, child) => Transform(
          alignment: Alignment.center,
          transform: m,
          child: child,
        ),
        child: widget.child,
      ),
    );
  }
}

class _SpatialScrollSection extends StatelessWidget {
  final ScrollController scrollController;
  final Widget child;

  const _SpatialScrollSection({
    required this.scrollController,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: scrollController,
      builder: (context, childWidget) {
        final renderObject = context.findRenderObject();
        double scale = 1.0;
        double tiltX = 0.0;
        double opacity = 1.0;

        if (renderObject is RenderBox && renderObject.hasSize) {
          final viewportH = MediaQuery.of(context).size.height;
          final offsetY = renderObject.localToGlobal(Offset.zero).dy;
          final centerY = offsetY + renderObject.size.height / 2.0;
          final normalized = ((centerY - viewportH / 2.0) / viewportH).clamp(-1.0, 1.0);
          final absNorm = normalized.abs();

          scale = (1.0 - absNorm * 0.12).clamp(0.85, 1.0);
          tiltX = normalized * 0.16;
          opacity = (1.0 - absNorm * 0.30).clamp(0.68, 1.0);
        }

        final matrix = Matrix4.identity()
          ..setEntry(3, 2, 0.0012)
          ..rotateX(tiltX)
          ..scaleByDouble(scale, scale, 1.0, 1.0);

        return Opacity(
          opacity: opacity,
          child: Transform(
            alignment: Alignment.center,
            transform: matrix,
            child: childWidget,
          ),
        );
      },
      child: child,
    );
  }
}

class _VintageBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Soft warm ambient radial glows
    final glowPaint1 = Paint()
      ..shader = RadialGradient(
        colors: [
          WebColors.warmBeige.withValues(alpha: 0.75),
          WebColors.paperCream.withValues(alpha: 0.0),
        ],
      ).createShader(Rect.fromCircle(
        center: Offset(size.width * 0.82, size.height * 0.22),
        radius: size.width * 0.45,
      ));
    canvas.drawRect(Offset.zero & size, glowPaint1);

    final glowPaint2 = Paint()
      ..shader = RadialGradient(
        colors: [
          WebColors.mutedTerracotta.withValues(alpha: 0.08),
          WebColors.paperCream.withValues(alpha: 0.0),
        ],
      ).createShader(Rect.fromCircle(
        center: Offset(size.width * 0.15, size.height * 0.65),
        radius: size.width * 0.4,
      ));
    canvas.drawRect(Offset.zero & size, glowPaint2);

    // Subtle vintage ruled notebook lines
    final linePaint = Paint()
      ..color = WebColors.paperBorder.withValues(alpha: 0.28)
      ..strokeWidth = 1.0;
    const step = 42.0;
    for (double y = step; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), linePaint);
    }

    // Delicate vertical slam-book margin line on wider screens
    if (size.width > 760) {
      final marginPaint = Paint()
        ..color = WebColors.mutedTerracotta.withValues(alpha: 0.14)
        ..strokeWidth = 1.2;
      canvas.drawLine(
        const Offset(44, 0),
        Offset(44, size.height),
        marginPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class LegalPage extends StatelessWidget {
  final String title;
  final String body;

  const LegalPage({
    super.key,
    required this.title,
    required this.body,
  });

  List<(String, String)> _parseSections(String raw) {
    final blocks = raw.split('\n\n');
    final result = <(String, String)>[];
    for (final block in blocks) {
      final lines = block.trim().split('\n');
      if (lines.isEmpty) continue;
      if (lines.first.startsWith('Effective Date:')) continue;
      if (lines.length >= 2) {
        result.add((lines.first, lines.sublist(1).join('\n')));
      }
    }
    return result;
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 820;
    final isPrivacy = title.toLowerCase().contains('privacy');
    final sections = _parseSections(body);

    return Scaffold(
      backgroundColor: WebColors.paperCream,
      body: CustomPaint(
        painter: _VintageBackgroundPainter(),
        child: Column(
          children: [
            Container(
              decoration: const BoxDecoration(
                color: WebColors.paperCream,
                border: Border(
                  bottom: BorderSide(color: WebColors.paperBorder, width: 1),
                ),
              ),
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? 20 : 56,
                vertical: 14,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1180),
                  child: Row(
                    children: [
                      TextButton.icon(
                        onPressed: () {
                          if (Navigator.canPop(context)) {
                            Navigator.pop(context);
                          } else {
                            Navigator.pushReplacementNamed(context, '/');
                          }
                        },
                        icon: const Icon(
                          Icons.arrow_back_rounded,
                          color: WebColors.diaryBrown,
                        ),
                        label: const Text(
                          'Back to Home',
                          style: TextStyle(
                            fontFamily: 'Lora',
                            fontWeight: FontWeight.w700,
                            color: WebColors.diaryBrown,
                          ),
                        ),
                      ),
                      const Spacer(),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(
                          'assets/images/app_store_icon_1024x1024.png',
                          width: 30,
                          height: 30,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'Dear Stranger',
                        style: TextStyle(
                          fontFamily: 'PlayfairDisplay',
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: WebColors.inkBrown,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 20 : 48,
                  vertical: 42,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 820),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: WebColors.warmBeige,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(color: WebColors.paperBorder),
                              ),
                              child: Icon(
                                isPrivacy
                                    ? Icons.privacy_tip_outlined
                                    : Icons.gavel_rounded,
                                color: WebColors.diaryBrown,
                                size: 28,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    title,
                                    style: TextStyle(
                                      fontFamily: 'PlayfairDisplay',
                                      fontSize: isMobile ? 30 : 40,
                                      fontWeight: FontWeight.w700,
                                      color: WebColors.inkBrown,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  const Text(
                                    'Effective Date: November 12, 2026 • Dear Stranger',
                                    style: TextStyle(
                                      fontFamily: 'Lora',
                                      fontSize: 14,
                                      color: WebColors.softTaupe,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        Wrap(
                          spacing: 10,
                          runSpacing: 8,
                          children: [
                            _metaChip(
                              Icons.person_outline_rounded,
                              'Developer: Syed Mohamed Afsal N',
                            ),
                            _metaChip(
                              Icons.mail_outline_rounded,
                              'afsalsyedmohamed@gmail.com',
                            ),
                          ],
                        ),
                        const SizedBox(height: 28),
                        for (final sec in sections)
                          Container(
                            width: double.infinity,
                            margin: const EdgeInsets.only(bottom: 16),
                            padding: const EdgeInsets.all(22),
                            decoration: BoxDecoration(
                              color: WebColors.polaroidFrame,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: WebColors.paperBorder),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x0D493629),
                                  blurRadius: 16,
                                  offset: Offset(0, 6),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  sec.$1,
                                  style: const TextStyle(
                                    fontFamily: 'PlayfairDisplay',
                                    fontSize: 19,
                                    fontWeight: FontWeight.w700,
                                    color: WebColors.diaryBrown,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  sec.$2,
                                  style: const TextStyle(
                                    fontFamily: 'Lora',
                                    fontSize: 15,
                                    height: 1.7,
                                    color: WebColors.inkBrown,
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _metaChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: WebColors.warmBeige.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: WebColors.paperBorder),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: WebColors.diaryBrown),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'Lora',
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: WebColors.inkBrown,
            ),
          ),
        ],
      ),
    );
  }
}
