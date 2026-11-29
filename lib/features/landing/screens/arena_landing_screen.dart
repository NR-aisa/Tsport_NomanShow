import 'dart:ui';
import 'package:flutter/material.dart';

import '../../../core/theme/app_typography.dart';
import '../../../shared/widgets/arena_video_player.dart';
import '../../../shared/widgets/arena_widgets.dart';

/// High-Converting, Pulse-Pounding Public Landing Page for JOMNITTAKU.
///
/// Theme: "Malaysia's 1st 24/7 Autonomous Unmanned Table Tennis Arena"
/// Location: 3 Damansara Mall, Level 2
/// Core Goal: Attract, excite, and convert visitors with raw athletic energy ("Are you feeling the energy?").
class ArenaLandingScreen extends StatefulWidget {
  final VoidCallback onLaunchHub;
  final VoidCallback onWalkInTap;
  final VoidCallback onViewCourtsTap;
  final VoidCallback onViewLeagueTap;

  const ArenaLandingScreen({
    super.key,
    required this.onLaunchHub,
    required this.onWalkInTap,
    required this.onViewCourtsTap,
    required this.onViewLeagueTap,
  });

  @override
  State<ArenaLandingScreen> createState() => _ArenaLandingScreenState();
}

class _ArenaLandingScreenState extends State<ArenaLandingScreen> {
  final ScrollController _scrollController = ScrollController();

  // Global Keys for smooth scrolling to sections
  final GlobalKey _vibeKey = GlobalKey();
  final GlobalKey _howItWorksKey = GlobalKey();
  final GlobalKey _courtsKey = GlobalKey();
  final GlobalKey _pricingKey = GlobalKey();
  final GlobalKey _locationKey = GlobalKey();

  // Active court for mini-interactive floorplan preview
  int _selectedPreviewCourt = 4; // Center Court (T04)

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollTo(GlobalKey key) {
    final ctx = key.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  // Design Tokens
  static const Color luxuryBg = Color(0xFF0C0E15);
  static const Color luxuryCard = Color(0xFF161925);
  static const Color luxuryCardElevated = Color(0xFF1E2232);
  static const Color luxuryCoralRose = Color(0xFFFF4B72);
  static const Color luxuryVoltEmerald = Color(0xFF10B981);
  static const Color luxuryElectricCyan = Color(0xFF00F0FF);
  static const Color luxuryGold = Color(0xFFF59E0B);
  static const Color luxuryMuted = Color(0xFF8A90A5);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: luxuryBg,
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Top Glass Navbar
            _buildNavbar(context),

            // Hero Section: "Midnight Smashes. Zero Staff."
            _buildHeroSection(context),

            // Live Arena Energy & Stats Ticker
            _buildLiveEnergyTicker(context),

                // Section 2: "How It Works" (4-Step Unmanned Funnel)
                _buildHowItWorksSection(context),

                // Section 3: "Are You Feeling The Energy?" (Vibe & Culture Bento Grid)
                _buildVibeCultureSection(context),

                // Section 4: Live 10-Court Interactive Radar Teaser
                _buildLiveCourtsTeaser(context),

                // Section 5: Arena Passes & Transparent Pricing
                _buildPricingSection(context),

                // Section 6: How to Enter at Midnight (Mall Closed? No Problem!)
                _buildNightAccessSection(context),

                // Section 7: Final High-Voltage CTA Section
                _buildFinalCtaSection(context),

                // Section 8: Footer
                _buildFooter(context),
              ],
            ),
          ),
    );
  }

  // ========================================================================
  // 1. TOP GLASS NAVBAR (Adaptive to Real Screen & Simulated Viewports)
  // ========================================================================
  Widget _buildNavbar(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 768;
        final isCompact = constraints.maxWidth < 1100;

        return Container(
          decoration: BoxDecoration(
            color: luxuryBg.withValues(alpha: 0.85),
            border: Border(
              bottom: BorderSide(
                color: Colors.white.withValues(alpha: 0.08),
                width: 1,
              ),
            ),
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1240),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 16 : 32,
                  vertical: isMobile ? 12 : 16,
                ),
                child: Row(
                  children: [
                    // Brand Logo + Tag
                    MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child: GestureDetector(
                        onTap: () {
                          _scrollController.animateTo(
                            0,
                            duration: const Duration(milliseconds: 500),
                            curve: Curves.easeInOut,
                          );
                        },
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: isMobile ? 32 : 38,
                              height: isMobile ? 32 : 38,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: luxuryCoralRose.withValues(alpha: 0.15),
                                border: Border.all(
                                  color: luxuryCoralRose.withValues(alpha: 0.4),
                                  width: 1.5,
                                ),
                              ),
                              child: ClipOval(
                                child: Image.asset(
                                  'assets/images/company_logo.png',
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      'JOMNITTAKU',
                                      style: AppTypography.ui(
                                        fontSize: isMobile ? 13 : 15,
                                        fontWeight: FontWeight.w900,
                                        color: Colors.white,
                                        letterSpacing: 1.0,
                                      ),
                                    ),
                                    const SizedBox(width: 5),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 5,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        color: luxuryCoralRose.withValues(alpha: 0.2),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(
                                        '24/7',
                                        style: AppTypography.ui(
                                          fontSize: 8.5,
                                          fontWeight: FontWeight.w900,
                                          color: luxuryCoralRose,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                if (!isMobile)
                                  Text(
                                    'NO MAN SHOW • 3 DAMANSARA (L2)',
                                    style: AppTypography.ui(
                                      fontSize: 9,
                                      fontWeight: FontWeight.w700,
                                      color: luxuryVoltEmerald,
                                      letterSpacing: 0.8,
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),

                    const Spacer(),

                    // Desktop Nav Links (Hidden on Compact/Mobile)
                    if (!isCompact) ...[
                      const SizedBox(width: 20),
                      _buildNavLink('The Vibe', () => _scrollTo(_vibeKey)),
                      const SizedBox(width: 16),
                      _buildNavLink('How It Works', () => _scrollTo(_howItWorksKey)),
                      const SizedBox(width: 16),
                      _buildNavLink('10 Courts', () => _scrollTo(_courtsKey)),
                      const SizedBox(width: 16),
                      _buildNavLink('Passes & Pricing', () => _scrollTo(_pricingKey)),
                      const SizedBox(width: 16),
                      _buildNavLink('Tournaments', widget.onViewLeagueTap),
                      const Spacer(),
                    ],

                    // Live Courts Badge (clickable to open Radar, compact on mobile)
                    if (!isMobile)
                      MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: GestureDetector(
                          onTap: widget.onViewCourtsTap,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: luxuryVoltEmerald.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: luxuryVoltEmerald.withValues(alpha: 0.35),
                                width: 1,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 7,
                                  height: 7,
                                  decoration: const BoxDecoration(
                                    color: luxuryVoltEmerald,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  '6 OF 10 FREE',
                                  style: AppTypography.ui(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w900,
                                    color: luxuryVoltEmerald,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                    if (!isMobile) const SizedBox(width: 10),

                    // Action Button / Capsule
                    isMobile
                        ? ArenaInteractiveButton(
                            label: 'Walk In (RM17)',
                            icon: Icons.bolt_rounded,
                            onTap: widget.onWalkInTap,
                            isPrimary: true,
                            fontSize: 11,
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                          )
                        : Container(
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.05),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.12),
                                width: 1,
                              ),
                            ),
                            padding: const EdgeInsets.all(3),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                // State A: Instant Walk-In
                                ArenaInteractiveButton(
                                  label: 'Walk In (RM17)',
                                  icon: Icons.bolt_rounded,
                                  onTap: widget.onWalkInTap,
                                  isPrimary: true,
                                  fontSize: 11,
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                  borderRadius: BorderRadius.circular(9),
                                ),
                                const SizedBox(width: 4),
                                // State B: Arena Hub Destination
                                ArenaInteractiveButton(
                                  label: 'Arena Hub →',
                                  icon: Icons.grid_view_rounded,
                                  onTap: widget.onLaunchHub,
                                  isPrimary: false,
                                  fontSize: 11,
                                  padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
                                  borderRadius: BorderRadius.circular(9),
                                ),
                              ],
                            ),
                          ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildNavLink(String label, VoidCallback onTap) {
    return SoftHoverButton(
      onTap: onTap,
      builder: (context, isHovered) {
        return AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 160),
          curve: Curves.easeOutCubic,
          style: AppTypography.ui(
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
            color: isHovered ? Colors.white : luxuryMuted,
          ),
          child: Text(label),
        );
      },
    );
  }

  // ========================================================================
  // 2. HERO SECTION ("Midnight Smashes. Zero Staff.")
  // KITA Full-Screen First View: Desktop 100vh Full-Bleed Canvas + Mobile Media-First Stage
  // ========================================================================
  Widget _buildHeroSection(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth >= 960;
        final isTablet = constraints.maxWidth >= 600 && constraints.maxWidth < 960;
        final isMobile = constraints.maxWidth < 600;

        // Dedicated Mobile Architecture (Stacked)
        if (isMobile) {
          return _buildMobileHeroSection(context);
        }

        // Dedicated Tablet Architecture (Top Cinematic 16:9 Video Stage + 2-Column Content Below)
        if (isTablet) {
          return _buildTabletHeroSection(context);
        }

        final screenHeight = MediaQuery.of(context).size.height;
        // On desktop, full viewport height (minus navbar 65px) so the hero feels cinematic and expansive
        final heroMinHeight = isDesktop 
            ? (screenHeight - 65).clamp(720.0, 1080.0) 
            : 0.0;

        return ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: heroMinHeight,
            minWidth: double.infinity,
          ),
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              // --------------------------------------------------------------
              // LAYER 1: Full-Bleed 100vh Background Video Canvas
              // --------------------------------------------------------------
              const Positioned.fill(
                child: IgnorePointer(
                  child: ArenaVideoPlayer(
                    videoPath: 'videos/arena_highlight.mp4',
                    fallbackImagePath: 'assets/images/arena_match_intensity.jpg',
                    borderRadius: 0,
                    showVignette: false,
                  ),
                ),
              ),

              // --------------------------------------------------------------
              // LAYER 2: Subtle Directional Scrim Overlay (KITA Technique)
              // Crystal clear at top, soft translucent at bottom for perfect readability
              // --------------------------------------------------------------
              Positioned.fill(
                child: IgnorePointer(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          const Color(0xFF0A0B10).withValues(alpha: 0.15),
                          const Color(0xFF0A0B10).withValues(alpha: 0.02),
                          const Color(0xFF0A0B10).withValues(alpha: 0.10),
                          const Color(0xFF0A0B10).withValues(alpha: 0.20),
                          const Color(0xFF0A0B10).withValues(alpha: 0.32),
                        ],
                        stops: const [0.0, 0.35, 0.60, 0.82, 1.0],
                      ),
                    ),
                  ),
                ),
              ),

              // --------------------------------------------------------------
              // LAYER 3: Clean, Focused Content Layer (Anchored to Bottom Edge)
              // --------------------------------------------------------------
              Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: heroMinHeight,
                    maxWidth: 1240,
                  ),
                  child: Container(
                    alignment: Alignment.bottomCenter,
                    padding: EdgeInsets.fromLTRB(
                      isMobile ? 16 : 32,
                      isDesktop ? 80 : 40,
                      isMobile ? 16 : 32,
                      isDesktop ? 40 : 28,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        // Left Column: Clean, High-Impact Narrative
                        Expanded(
                          flex: 55,
                          child: _buildHeroLeftContent(context, isMobile: false),
                        ),
                        const SizedBox(width: 48),
                        // Right Column: Focused Offer Card
                        Expanded(
                          flex: 45,
                          child: _buildHeroRightCard(context, isMobile: false),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ========================================================================
  // TABLET HERO SECTION (Overlay Content Directly Over Video, Matching Web)
  // ========================================================================
  Widget _buildTabletHeroSection(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(
        minHeight: 540,
        minWidth: double.infinity,
      ),
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          const Positioned.fill(
            child: IgnorePointer(
              child: ArenaVideoPlayer(
                videoPath: 'videos/arena_highlight.mp4',
                fallbackImagePath: 'assets/images/arena_match_intensity.jpg',
                borderRadius: 0,
                showVignette: false,
              ),
            ),
          ),
          Positioned.fill(
            child: IgnorePointer(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      const Color(0xFF0A0B10).withValues(alpha: 0.15),
                      const Color(0xFF0A0B10).withValues(alpha: 0.04),
                      const Color(0xFF0A0B10).withValues(alpha: 0.18),
                      const Color(0xFF0A0B10).withValues(alpha: 0.36),
                    ],
                    stops: const [0.0, 0.35, 0.65, 1.0],
                  ),
                ),
              ),
            ),
          ),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 880),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 60, 24, 32),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      flex: 54,
                      child: _buildHeroLeftContent(context, isMobile: true),
                    ),
                    const SizedBox(width: 24),
                    Expanded(
                      flex: 46,
                      child: _buildHeroRightCard(context, isMobile: true),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ========================================================================
  // MOBILE HERO SECTION (Stacked Architecture)
  // ========================================================================
  Widget _buildMobileHeroSection(BuildContext context) {
    return Container(
      color: const Color(0xFF0A0B10),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // 1. Cinematic 16:9 Video Canvas
          const AspectRatio(
            aspectRatio: 16 / 9,
            child: ArenaVideoPlayer(
              videoPath: 'videos/arena_highlight.mp4',
              fallbackImagePath: 'assets/images/arena_match_intensity.jpg',
              borderRadius: 16,
              showVignette: false,
            ),
          ),
          const SizedBox(height: 20),
          // 2. Headline & Buttons
          _buildHeroLeftContent(context, isMobile: true),
          const SizedBox(height: 18),
          // 3. Offer Card
          _buildHeroRightCard(context, isMobile: true),
        ],
      ),
    );
  }

  Widget _buildHeroLeftContent(BuildContext context, {bool isMobile = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Clean, High-Impact Headline (2-Color Discipline: Crisp White + Single Coral Accent)
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: 'Midnight Smashes.\n',
                style: AppTypography.ui(
                  fontSize: isMobile ? 32 : 48,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                  height: 1.12,
                  letterSpacing: -0.5,
                ).copyWith(
                  shadows: [
                    Shadow(
                      color: Colors.black.withValues(alpha: 0.75),
                      blurRadius: 16,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
              ),
              TextSpan(
                text: 'Zero Staff.',
                style: AppTypography.ui(
                  fontSize: isMobile ? 32 : 48,
                  fontWeight: FontWeight.w900,
                  color: const Color(0xFFFF5C38),
                  height: 1.12,
                  letterSpacing: -0.5,
                ).copyWith(
                  shadows: [
                    Shadow(
                      color: Colors.black.withValues(alpha: 0.75),
                      blurRadius: 16,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: isMobile ? 12 : 16),

        // Short, Punchy 2-Line Subtitle (No Paragraph Wall)
        Text(
          '10 Olympic ITTF tables, robot ball dispensers, and optical smash tracking. Open 24/7 at 3 Damansara Mall (Level 2). Scan, enter, and play.',
          style: AppTypography.ui(
            fontSize: isMobile ? 13.5 : 16,
            fontWeight: FontWeight.w400,
            color: const Color(0xFFCBD5E1),
            height: 1.5,
          ),
        ),

        SizedBox(height: isMobile ? 22 : 28),

        // 2 Clean Buttons (Exactly like KITA's [Courses] and [Our Impact])
        // With luxury satisfying hover color transitions
        Row(
          children: [
            // Primary Action Button (Solid Coral -> Electric Golden Amber on Hover)
            ArenaInteractiveButton(
              label: 'Walk In (RM17)',
              onTap: widget.onWalkInTap,
              isPrimary: true,
              fontSize: isMobile ? 13 : 14,
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? 18 : 24,
                vertical: isMobile ? 12 : 14,
              ),
            ),

            const SizedBox(width: 14),

            // Secondary Action Button (Clean Ghost Outline -> Solid White on Hover)
            ArenaInteractiveButton(
              label: 'Live Arena Hub',
              onTap: widget.onLaunchHub,
              isPrimary: false,
              fontSize: isMobile ? 13 : 14,
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? 18 : 24,
                vertical: isMobile ? 12 : 14,
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ========================================================================
  // KITA FLOATING HERO OFFER CARD (Right Column)
  // Single Clear Offer: Clean, Ultra-Readable, Zero Visual Clutter
  // ========================================================================
  Widget _buildHeroRightCard(BuildContext context, {bool isMobile = false}) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF0F121C).withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(isMobile ? 18 : 20),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.18),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isMobile ? 0.15 : 0.20),
            blurRadius: isMobile ? 14 : 18,
            offset: Offset(0, isMobile ? 4 : 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(isMobile ? 18 : 20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
          child: Padding(
            padding: EdgeInsets.all(isMobile ? 18 : 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Top Offer Pill & Location Badge
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFF5C38).withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        'INSTANT PASS',
                        style: AppTypography.ui(
                          fontSize: 9.5,
                          fontWeight: FontWeight.w900,
                          color: const Color(0xFFFF5C38),
                          letterSpacing: 0.6,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.06),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.12),
                          width: 1,
                        ),
                      ),
                      child: Text(
                        '3 DAMANSARA (L2)',
                        style: AppTypography.ui(
                          fontSize: 9.5,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF94A3B8),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                // Card Main Headline (White + Coral Accent)
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'Get In. ',
                        style: AppTypography.ui(
                          fontSize: isMobile ? 20 : 23,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          height: 1.2,
                        ),
                      ),
                      TextSpan(
                        text: 'Start Playing.',
                        style: AppTypography.ui(
                          fontSize: isMobile ? 20 : 23,
                          fontWeight: FontWeight.w900,
                          color: const Color(0xFFFF5C38),
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  'Dynamic QR unlocks turnstiles in 0.3s. No receptionist, no booking friction, no queues.',
                  style: AppTypography.ui(
                    fontSize: isMobile ? 12 : 13,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF94A3B8),
                    height: 1.4,
                  ),
                ),

                const SizedBox(height: 14),

                // Clean Checklist (Exactly like KITA's bundle list)
                _buildCleanCheckItem('10 ITTF Olympic Tables (6 Free Now)', isMobile: isMobile),
                const SizedBox(height: 7),
                _buildCleanCheckItem('Carbon Pro Rackets & Balls Included', isMobile: isMobile),
                const SizedBox(height: 7),
                _buildCleanCheckItem('Smart Robot Ball Dispensers Active', isMobile: isMobile),
                const SizedBox(height: 7),
                _buildCleanCheckItem('60 FPS AI Smash Tracking & Speedometer', isMobile: isMobile),

                const SizedBox(height: 22),

                // Clean Solid Action Button (Like KITA's [BOOK NOW] -> Electric Golden Amber on hover)
                ArenaInteractiveButton(
                  label: 'Unlock Turnstile (RM17)',
                  icon: Icons.arrow_forward_rounded,
                  onTap: widget.onWalkInTap,
                  isPrimary: true,
                  isFullWidth: true,
                  fontSize: isMobile ? 13 : 14,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),

                const SizedBox(height: 10),

                // Quiet secondary link
                Center(
                  child: MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: GestureDetector(
                      onTap: () => _scrollTo(_pricingKey),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'or RM27/mo Unlimited VIP Pass',
                            style: AppTypography.ui(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF94A3B8),
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(Icons.arrow_forward_rounded, size: 12, color: Color(0xFF94A3B8)),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCleanCheckItem(String text, {bool isMobile = false}) {
    return Row(
      children: [
        Container(
          width: 5,
          height: 5,
          decoration: const BoxDecoration(
            color: Color(0xFFFF5C38),
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: AppTypography.ui(
              fontSize: isMobile ? 11.5 : 12.5,
              fontWeight: FontWeight.w600,
              color: Colors.white.withValues(alpha: 0.9),
            ),
          ),
        ),
      ],
    );
  }

  // ========================================================================
  // 3. LIVE ENERGY & STATS TICKER (Floating Glass Island with Razor Alignment)
  // ========================================================================
  Widget _buildLiveEnergyTicker(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth >= 960;

        return Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 1200),
            margin: EdgeInsets.symmetric(
              horizontal: isDesktop ? 40 : 16,
              vertical: 20,
            ),
            padding: EdgeInsets.symmetric(
              horizontal: isDesktop ? 28 : 16,
              vertical: isDesktop ? 22 : 18,
            ),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.03),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.08),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.25),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: isDesktop
                ? Row(
                    children: [
                      Expanded(
                        child: _build3TierStat(
                          kicker: 'ALWAYS UNLOCKED',
                          metric: '24 / 7',
                          label: 'Open 365 Days • Midnight Friendly',
                          accentColor: luxuryVoltEmerald,
                        ),
                      ),
                      _buildStatDivider(),
                      Expanded(
                        child: _build3TierStat(
                          kicker: 'ITTF CERTIFIED',
                          metric: '10 Courts',
                          label: 'Olympic DHS & Nittaku Tables',
                          accentColor: luxuryMuted,
                        ),
                      ),
                      _buildStatDivider(),
                      Expanded(
                        child: _build3TierStat(
                          kicker: 'OPTICAL SPEED',
                          metric: '0.3 Sec',
                          label: 'Fastest Turnstile Gate in KL',
                          accentColor: luxuryMuted,
                        ),
                      ),
                      _buildStatDivider(),
                      Expanded(
                        child: _build3TierStat(
                          kicker: 'UNBEATABLE VALUE',
                          metric: '90 Sen',
                          label: 'Per Day Unlimited VIP Pass',
                          accentColor: luxuryMuted,
                        ),
                      ),
                      _buildStatDivider(),
                      Expanded(
                        child: _build3TierStat(
                          kicker: 'EDGE VISION',
                          metric: '60 FPS AI',
                          label: 'Smash Speed & Rally Camera',
                          accentColor: luxuryMuted,
                        ),
                      ),
                    ],
                  )
                : Wrap(
                    spacing: 16,
                    runSpacing: 18,
                    alignment: WrapAlignment.spaceEvenly,
                    children: [
                      _build3TierStatMobile(
                        kicker: 'ALWAYS UNLOCKED',
                        metric: '24 / 7',
                        label: 'Open 365 Days',
                        accentColor: luxuryVoltEmerald,
                      ),
                      _build3TierStatMobile(
                        kicker: 'ITTF CERTIFIED',
                        metric: '10 Courts',
                        label: 'Olympic Tables',
                        accentColor: luxuryMuted,
                      ),
                      _build3TierStatMobile(
                        kicker: 'OPTICAL SPEED',
                        metric: '0.3s Gate',
                        label: 'QR Turnstile',
                        accentColor: luxuryMuted,
                      ),
                      _build3TierStatMobile(
                        kicker: 'UNBEATABLE VALUE',
                        metric: '90 Sen/d',
                        label: 'VIP Unlimited',
                        accentColor: luxuryMuted,
                      ),
                      _build3TierStatMobile(
                        kicker: 'EDGE VISION',
                        metric: '60 FPS AI',
                        label: 'Smash Tracking',
                        accentColor: luxuryMuted,
                      ),
                    ],
                  ),
          ),
        );
      },
    );
  }

  Widget _buildStatDivider() {
    return Container(
      width: 1,
      height: 48,
      margin: const EdgeInsets.symmetric(horizontal: 12),
      color: Colors.white.withValues(alpha: 0.07),
    );
  }

  Widget _build3TierStat({
    required String kicker,
    required String metric,
    required String label,
    required Color accentColor,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          kicker,
          style: AppTypography.ui(
            fontSize: 9.5,
            fontWeight: FontWeight.w900,
            color: accentColor,
            letterSpacing: 0.8,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 4),
        Text(
          metric,
          style: AppTypography.ui(
            fontSize: 24,
            fontWeight: FontWeight.w900,
            color: Colors.white,
            letterSpacing: 0.2,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          textAlign: TextAlign.center,
          style: AppTypography.ui(
            fontSize: 10.5,
            fontWeight: FontWeight.w600,
            color: luxuryMuted,
            height: 1.25,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  Widget _build3TierStatMobile({
    required String kicker,
    required String metric,
    required String label,
    required Color accentColor,
  }) {
    return SizedBox(
      width: 130,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            kicker,
            style: AppTypography.ui(
              fontSize: 9,
              fontWeight: FontWeight.w900,
              color: accentColor,
              letterSpacing: 0.6,
            ),
            maxLines: 1,
          ),
          const SizedBox(height: 3),
          Text(
            metric,
            style: AppTypography.ui(
              fontSize: 20,
              fontWeight: FontWeight.w900,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            textAlign: TextAlign.center,
            style: AppTypography.ui(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: luxuryMuted,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  // ========================================================================
  // 4. "HOW IT WORKS" (4-STEP UNMANNED FUNNEL)
  // ========================================================================
  Widget _buildHowItWorksSection(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth >= 960;
        final isTablet = constraints.maxWidth >= 600 && constraints.maxWidth < 960;
        final isMobile = constraints.maxWidth < 600;

        final card1 = _buildStepCard(
          step: '01',
          spec: '24/7 P2 LIFT',
          progress: 0.25,
          title: 'Show Up Anytime (24/7)',
          desc:
              'Arrive at 2 PM or 3 AM. Basement P2 lifts take you straight up to Level 2 even when the mall is dark.',
          icon: Icons.schedule_rounded,
          isFixedRow: isDesktop || isTablet,
        );
        final card2 = _buildStepCard(
          step: '02',
          spec: '300MS GATE',
          progress: 0.50,
          title: '0.3s Optical QR Turnstile',
          desc:
              'Flash your phone QR code at Gate 1 or 2. Optical sensors verify and unlock gates in 300 milliseconds.',
          icon: Icons.qr_code_scanner_rounded,
          isFixedRow: isDesktop || isTablet,
        );
        final card3 = _buildStepCard(
          step: '03',
          spec: 'ITTF 3★ AUTO',
          progress: 0.75,
          title: 'Smart Robot Dispensers',
          desc:
              'Sanitized ITTF 3-star balls dispense automatically. Professional carbon composite paddles ready in your locker.',
          icon: Icons.sports_tennis_rounded,
          isFixedRow: isDesktop || isTablet,
        );
        final card4 = _buildStepCard(
          step: '04',
          spec: '60 FPS VISION',
          progress: 1.0,
          title: 'AI Optical HUD & XP Rewards',
          desc:
              'Overhead 60 FPS vision cameras record smash speed and rally scores. Earn XP to climb the Leaderboard.',
          icon: Icons.military_tech_rounded,
          isFixedRow: isDesktop || isTablet,
        );

        return Container(
          key: _howItWorksKey,
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 16 : 32,
            vertical: isDesktop ? 64 : 44,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1240),
              child: Column(
                children: [
                  _buildSectionHeader(
                    tag: 'HOW IT WORKS',
                    title: 'How It Works in 4 Frictionless Steps',
                    subtitle:
                        'No reception desk, no queues, no phone bookings. Complete autonomy from parking lot to match point.',
                  ),
                  SizedBox(height: isMobile ? 28 : 40),
                  if (isDesktop || isTablet)
                    Column(
                      children: [
                        IntrinsicHeight(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(child: card1),
                              const SizedBox(width: 16),
                              Expanded(child: card2),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        IntrinsicHeight(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(child: card3),
                              const SizedBox(width: 16),
                              Expanded(child: card4),
                            ],
                          ),
                        ),
                      ],
                    )
                  else
                    Column(
                      children: [
                        card1,
                        const SizedBox(height: 14),
                        card2,
                        const SizedBox(height: 14),
                        card3,
                        const SizedBox(height: 14),
                        card4,
                      ],
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildStepCard({
    required String step,
    required String spec,
    required double progress,
    required String title,
    required String desc,
    required IconData icon,
    required bool isFixedRow,
  }) {
    const emerald = Color(0xFF10B981);

    return SoftHoverButton(
      onTap: () {},
      builder: (context, isHovered) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          curve: Curves.easeOutCubic,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: isHovered
                  ? [const Color(0xFF1D2234), const Color(0xFF141825)]
                  : [const Color(0xFF161A26), const Color(0xFF11141D)],
            ),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: isHovered
                  ? Colors.white.withValues(alpha: 0.22)
                  : Colors.white.withValues(alpha: 0.08),
              width: 1,
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(17),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FractionallySizedBox(
                  widthFactor: progress,
                  child: Container(
                    height: 2,
                    color: emerald.withValues(alpha: isHovered ? 0.9 : 0.55),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(isFixedRow ? 20 : 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                              color: const Color(0xFF1B2030),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.10),
                              ),
                            ),
                            child: Icon(icon, color: emerald, size: 19),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.05),
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.08),
                              ),
                            ),
                            child: Text(
                              ' · ',
                              style: AppTypography.ui(
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                                color: const Color(0xFF94A3B8),
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        title,
                        style: AppTypography.ui(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          height: 1.25,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        desc,
                        style: AppTypography.ui(
                          fontSize: 12.5,
                          color: const Color(0xFF8A94A6),
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildVibeCultureSection(BuildContext context) {
    return Container(
      key: _vibeKey,
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 70),
      decoration: BoxDecoration(
        color: luxuryCard.withValues(alpha: 0.4),
      ),
      child: Column(
        children: [
          _buildSectionHeader(
            tag: 'ARE YOU FEELING THE ENERGY?',
            title: 'Table Tennis Like You’ve Never Seen Before',
            subtitle:
                'Forget humid community halls with broken nets. JOMNITTAKU combines cyberpunk stadium lighting, Olympic tournament hardware, and electric 24/7 culture.',
          ),
          const SizedBox(height: 48),

          // Bento Grid: 2 rows with Real High-Intensity Photography
          LayoutBuilder(
            builder: (context, constraints) {
              final isDesktop = constraints.maxWidth >= 960;
              return Column(
                children: [
                  // Row 1: Midnight Owl Culture + 90 sen pass
                  isDesktop
                      ? IntrinsicHeight(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                            Expanded(
                              flex: 58,
                              child: _buildBentoCard(
                                tag: '12 AM – 8 AM MIDNIGHT CHILL',
                                title: 'The 3 AM Table Tennis Rush',
                                desc:
                                    'When the city goes to sleep, the smashes get louder. Enjoy 50% discount during midnight happy hours, ambient lofi-electronic beats, and zero queue stress.',
                                icon: Icons.dark_mode_rounded,
                                accentColor: const Color(0xFF818CF8),
                                badgeText: '50% OFF MIDNIGHT',
                                backgroundImageAsset: 'assets/images/arena_match_intensity.jpg',
                                ctaLabel: 'Experience Midnight Rush',
                                onTap: widget.onWalkInTap,
                              ),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              flex: 42,
                              child: _buildBentoCard(
                                tag: 'UNBEATABLE VALUE',
                                title: '90 Sen / Day Freedom',
                                desc:
                                    'Cheaper than a cup of Kopi Ais (RM0.90/day). One monthly VIP pass gives you and your friends 24/7 unlimited walk-in freedom.',
                                icon: Icons.stars_rounded,
                                accentColor: luxuryCoralRose,
                                badgeText: 'RM27 / MO',
                                ctaLabel: 'View VIP Passes',
                                onTap: widget.onWalkInTap,
                              ),
                            ),
                          ],
                        ),
                      )
                      : Column(
                          children: [
                            _buildBentoCard(
                              tag: '12 AM – 8 AM MIDNIGHT CHILL',
                              title: 'The 3 AM Table Tennis Rush',
                              desc:
                                    'When the city goes to sleep, the smashes get louder. Enjoy 50% discount during midnight happy hours, ambient lofi-electronic beats, and zero queue stress.',
                              icon: Icons.dark_mode_rounded,
                              accentColor: const Color(0xFF818CF8),
                              badgeText: '50% OFF MIDNIGHT',
                              backgroundImageAsset: 'assets/images/arena_match_intensity.jpg',
                              ctaLabel: 'Experience Midnight Rush',
                              onTap: widget.onWalkInTap,
                            ),
                            const SizedBox(height: 16),
                            _buildBentoCard(
                              tag: 'UNBEATABLE VALUE',
                              title: '90 Sen / Day Freedom',
                              desc:
                                  'Cheaper than a cup of Kopi Ais (RM0.90/day). One monthly VIP pass gives you 24/7 unlimited walk-in freedom.',
                              icon: Icons.stars_rounded,
                              accentColor: luxuryCoralRose,
                              badgeText: 'RM27 / MO',
                              ctaLabel: 'View VIP Passes',
                              onTap: widget.onWalkInTap,
                            ),
                          ],
                        ),

                  const SizedBox(height: 20),

                  // Row 2: 1v1 Challenge Pot + ITTF Olympic standard
                  isDesktop
                      ? IntrinsicHeight(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                            Expanded(
                              flex: 42,
                              child: _buildBentoCard(
                                tag: 'LIVE RADAR CHALLENGE',
                                title: '1v1 Match Pots & Elo Rank',
                                desc:
                                    'Scan the radar for nearby rivals. Bet XP or cash pots (RM50 – RM200) in verified AI-scored 1v1 matches.',
                                icon: Icons.local_fire_department_rounded,
                                accentColor: luxuryGold,
                                badgeText: 'RM200 POTS',
                                backgroundImageAsset: 'assets/images/arena_live_rally.jpg',
                                ctaLabel: 'Find Rivals on Radar',
                                onTap: widget.onViewCourtsTap,
                              ),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              flex: 58,
                              child: _buildBentoCard(
                                tag: 'ITTF OLYMPIC EQUIPMENT',
                                title: 'Pro DHS & Nittaku Tables',
                                desc:
                                    'Championship-standard DHS Rainbow & Nittaku Premium 25mm bounce surfaces. Dual-split climate chillers (23°C / 54% humidity) and 480 Lux anti-stroboscopic LED lighting.',
                                icon: Icons.verified_rounded,
                                accentColor: luxuryVoltEmerald,
                                badgeText: '100% ITTF CERTIFIED',
                                backgroundImageAsset: 'assets/images/arena_table_equipment.jpg',
                                ctaLabel: 'Check Table Availability',
                                onTap: widget.onViewCourtsTap,
                              ),
                            ),
                          ],
                        ),
                      )
                      : Column(
                          children: [
                            _buildBentoCard(
                              tag: 'LIVE RADAR CHALLENGE',
                              title: '1v1 Match Pots & Elo Rank',
                              desc:
                                  'Scan the radar for nearby rivals. Bet XP or cash pots in verified AI-scored 1v1 matches.',
                              icon: Icons.local_fire_department_rounded,
                              accentColor: luxuryGold,
                              badgeText: 'RM200 POTS',
                              backgroundImageAsset: 'assets/images/arena_live_rally.jpg',
                              ctaLabel: 'Find Rivals on Radar',
                              onTap: widget.onViewCourtsTap,
                            ),
                            const SizedBox(height: 16),
                            _buildBentoCard(
                              tag: 'ITTF OLYMPIC EQUIPMENT',
                              title: 'Pro DHS & Nittaku Tables',
                              desc:
                                  'Championship-standard DHS Rainbow & Nittaku Premium 25mm surfaces. 23°C climate chillers and 480 Lux lighting.',
                              icon: Icons.verified_rounded,
                              accentColor: luxuryVoltEmerald,
                              badgeText: '100% ITTF CERTIFIED',
                              backgroundImageAsset: 'assets/images/arena_table_equipment.jpg',
                              ctaLabel: 'Check Table Availability',
                              onTap: widget.onViewCourtsTap,
                            ),
                          ],
                        ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildBentoCard({
    required String tag,
    required String title,
    required String desc,
    required IconData icon,
    required Color accentColor,
    required String badgeText,
    String? backgroundImageAsset,
    VoidCallback? onTap,
    String? ctaLabel,
  }) {
    return SoftHoverButton(
      onTap: onTap ?? widget.onWalkInTap,
      builder: (context, isHovered) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          curve: Curves.easeOutCubic,
          decoration: BoxDecoration(
            color: isHovered ? luxuryCardElevated : luxuryCard,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: isHovered
                  ? Colors.white.withValues(alpha: 0.24)
                  : Colors.white.withValues(alpha: 0.08),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: isHovered ? 0.35 : 0.25),
                blurRadius: isHovered ? 22 : 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Dr. Arefin Canonical Pattern: 16/10 High-Res Image Header
            if (backgroundImageAsset != null)
              AspectRatio(
                aspectRatio: 16 / 10,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(
                      backgroundImageAsset,
                      fit: BoxFit.cover,
                    ),
                    // Subtle bottom vignette gradient to blend image seamlessly into card body
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            luxuryCard.withValues(alpha: 0.45),
                            luxuryCard,
                          ],
                          stops: const [0.35, 0.78, 1.0],
                        ),
                      ),
                    ),
                    // Top floating badge
                    Positioned(
                      top: 14,
                      right: 14,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.7),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.15),
                            width: 1,
                          ),
                        ),
                        child: Text(
                          badgeText,
                          style: AppTypography.ui(
                            fontSize: 9.5,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

            // Card Body Content (Clean Typography & Accent Kicker)
            Padding(
              padding: const EdgeInsets.all(26),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: accentColor.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: accentColor.withValues(alpha: 0.35),
                            width: 1,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(icon, size: 14, color: accentColor),
                            const SizedBox(width: 6),
                            Text(
                              tag,
                              style: AppTypography.ui(
                                fontSize: 10,
                                fontWeight: FontWeight.w900,
                                color: accentColor,
                                letterSpacing: 0.6,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (backgroundImageAsset == null)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.08),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            badgeText,
                            style: AppTypography.ui(
                              fontSize: 9.5,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    title,
                    style: AppTypography.ui(
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    desc,
                    style: AppTypography.ui(
                      fontSize: 13.5,
                      color: const Color(0xFFBAC0D6),
                      height: 1.55,
                    ),
                  ),
                  if (ctaLabel != null && onTap != null) ...[
                    const SizedBox(height: 18),
                    MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child: GestureDetector(
                        onTap: onTap,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              ctaLabel,
                              style: AppTypography.ui(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w900,
                                color: accentColor,
                              ),
                            ),
                            const SizedBox(width: 5),
                            Icon(Icons.arrow_forward_rounded, size: 14, color: accentColor),
                          ],
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
        );
      },
    );
  }

  // ========================================================================
  // 6. LIVE 10-COURT INTERACTIVE RADAR TEASER
  // ========================================================================
  Widget _buildLiveCourtsTeaser(BuildContext context) {
    return Container(
      key: _courtsKey,
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 70),
      child: Column(
        children: [
          _buildSectionHeader(
            tag: 'LIVE VENUE MAP • 3 DAMANSARA LEVEL 2',
            title: '10 ITTF Courts. Check Status Right Now.',
            subtitle:
                'See which court is free before you arrive. Tap any table to preview hardware specifications.',
          ),
          const SizedBox(height: 40),

          // 10 Courts Interactive Floorplan
          Container(
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: luxuryCard,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.08),
              ),
            ),
            child: Column(
              children: [
                // Top Telemetry Header (wraps cleanly on mobile)
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 12,
                  runSpacing: 8,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.radar_rounded,
                          size: 16,
                          color: luxuryVoltEmerald,
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            'OPTICAL RADAR: 6 FREE • 3 IN PLAY • 1 RESERVED',
                            style: AppTypography.ui(
                              fontSize: 11,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                              letterSpacing: 0.6,
                            ),
                          ),
                        ),
                      ],
                    ),
                    MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child: GestureDetector(
                        onTap: widget.onViewCourtsTap,
                        child: Text(
                          'Open Full Screen Radar →',
                          style: AppTypography.ui(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w800,
                            color: luxuryCoralRose,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // 10 Tables Grid (4 per row on desktop, 2 per row on mobile)
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: 10,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: MediaQuery.sizeOf(context).width >= 900 ? 4 : 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: MediaQuery.sizeOf(context).width >= 900 ? 3.0 : 1.35,
                  ),
                  itemBuilder: (context, index) {
                    final courtNum = index + 1;
                    final courtId = 'T${courtNum.toString().padLeft(2, '0')}';

                    // Mock states matching actual venue
                    final isBusy = courtNum == 1 || courtNum == 2;
                    final isMatch = courtNum == 4;
                    final isReserved = courtNum == 9;

                    final isSelected = _selectedPreviewCourt == courtNum;

                    Color statusColor = luxuryVoltEmerald;
                    String statusText = 'FREE';
                    if (isBusy) {
                      statusColor = const Color(0xFFF59E0B);
                      statusText = 'IN PLAY';
                    } else if (isMatch) {
                      statusColor = luxuryCoralRose;
                      statusText = 'LIVE MATCH';
                    } else if (isReserved) {
                      statusColor = const Color(0xFF818CF8);
                      statusText = 'RESERVED';
                    }

                    return MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child: GestureDetector(
                        onTap: () {
                          setState(() => _selectedPreviewCourt = courtNum);
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 180),
                          width: 110,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 14,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? statusColor.withValues(alpha: 0.2)
                                : luxuryCardElevated,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: isSelected
                                  ? statusColor
                                  : Colors.white.withValues(alpha: 0.08),
                              width: isSelected ? 2 : 1,
                            ),
                          ),
                          child: Column(
                            children: [
                              // Ping Pong Table Icon Representation
                              Container(
                                width: 44,
                                height: 26,
                                decoration: BoxDecoration(
                                  color: statusColor.withValues(alpha: 0.25),
                                  borderRadius: BorderRadius.circular(4),
                                  border: Border.all(
                                    color: statusColor,
                                    width: 1.2,
                                  ),
                                ),
                                child: Center(
                                  child: Container(
                                    width: 1,
                                    height: 22,
                                    color: Colors.white.withValues(alpha: 0.5),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                courtId,
                                style: AppTypography.ui(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                statusText,
                                style: AppTypography.ui(
                                  fontSize: 9,
                                  fontWeight: FontWeight.w800,
                                  color: statusColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 24),

                // Selected Court Action Banner
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                  decoration: BoxDecoration(
                    color: luxuryCardElevated,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.08),
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: luxuryVoltEmerald.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          'T0$_selectedPreviewCourt',
                          style: AppTypography.ui(
                            fontSize: 12,
                            fontWeight: FontWeight.w900,
                            color: luxuryVoltEmerald,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          _selectedPreviewCourt == 4
                              ? 'Centre Stadium Court • ITTF Rainbow • Currently Live Match (Jason vs Alman)'
                              : 'Olympic Tournament Table • ITTF 3-Star Balls Ready • Anti-Glare 480 Lux',
                          style: AppTypography.ui(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 12),
                      GestureDetector(
                        onTap: widget.onWalkInTap,
                        child: MouseRegion(
                          cursor: SystemMouseCursors.click,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: luxuryCoralRose,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              'Unlock Gate to Play →',
                              style: AppTypography.ui(
                                fontSize: 11,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                              ),
                            ),
                          ),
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
    );
  }

  // ========================================================================
  // 7. PRICING & PASSES SECTION (2 Focused Tiers, Compact Layout)
  // ========================================================================
  Widget _buildPricingSection(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth >= 780;
        final isMobile = constraints.maxWidth < 600;

        final walkInCard = _buildPricingCard(
          tier: 'WALK-IN PASS',
          badgeText: 'PAY PER PLAY',
          price: 'RM17',
          period: '/ 1 hr session',
          desc: 'Instant entry for casual or midnight games.',
          features: const [
            '0.3s QR Turnstile Entry (No App Needed)',
            '2 Carbon Rackets & 10 ITTF Balls Included',
            '1-Hour Standard Court Access',
          ],
          ctaText: 'Get Walk-In Pass',
          isPopular: false,
          isDesktop: isDesktop,
          isMobile: isMobile,
          onTap: widget.onWalkInTap,
        );

        final vipCard = _buildPricingCard(
          tier: 'VIP UNLIMITED',
          badgeText: '90 SEN / DAY',
          price: 'RM27',
          period: '/ month',
          desc: 'Unlimited 24/7 play for regular smashers.',
          features: const [
            'Unlimited 24/7 Arena Access (All 10 Courts)',
            'Free Auto Ball Dispenser & AI Smash Radar',
            '50% Off Guest Passes + Priority Tables',
          ],
          ctaText: 'Get VIP Pass →',
          isPopular: true,
          isDesktop: isDesktop,
          isMobile: isMobile,
          onTap: widget.onWalkInTap,
        );

        return Container(
          key: _pricingKey,
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 16 : 32,
            vertical: isMobile ? 40 : 52,
          ),
          decoration: BoxDecoration(
            color: luxuryCard.withValues(alpha: 0.3),
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 820),
              child: Column(
                children: [
                  _buildSectionHeader(
                    tag: 'SIMPLE PRICING • NO HIDDEN FEES',
                    title: 'Two Ways to Play 24/7',
                    subtitle:
                        'Drop in once for RM17 or unlock unlimited monthly access for 90 sen a day.',
                  ),
                  SizedBox(height: isMobile ? 24 : 32),

                  isDesktop
                      ? IntrinsicHeight(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(child: walkInCard),
                              const SizedBox(width: 20),
                              Expanded(child: vipCard),
                            ],
                          ),
                        )
                      : Column(
                          children: [
                            vipCard,
                            const SizedBox(height: 16),
                            walkInCard,
                          ],
                        ),

                  const SizedBox(height: 18),

                  // Quiet single-line Tournament / League link instead of a 3rd heavy card
                  MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: GestureDetector(
                      onTap: widget.onViewLeagueTap,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Playing competitively? Explore Weekly Pro League & Rankings',
                            style: AppTypography.ui(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: luxuryMuted,
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(
                            Icons.arrow_forward_rounded,
                            size: 13,
                            color: luxuryCoralRose,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildPricingCard({
    required String tier,
    required String badgeText,
    required String price,
    required String period,
    required String desc,
    required List<String> features,
    required String ctaText,
    required bool isPopular,
    required bool isDesktop,
    required bool isMobile,
    required VoidCallback onTap,
  }) {
    return Container(
      padding: EdgeInsets.all(isMobile ? 18 : 22),
      decoration: BoxDecoration(
        color: isPopular ? luxuryCardElevated : luxuryCard,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isPopular
              ? luxuryCoralRose
              : Colors.white.withValues(alpha: 0.08),
          width: isPopular ? 1.5 : 1,
        ),
        boxShadow: isPopular
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.28),
                  blurRadius: 14,
                  offset: const Offset(0, 6),
                ),
              ]
            : const [],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Inline Tier + Pill Badge
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                tier,
                style: AppTypography.ui(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w900,
                  color: isPopular ? luxuryCoralRose : luxuryMuted,
                  letterSpacing: 0.8,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: isPopular
                      ? luxuryCoralRose
                      : Colors.white.withValues(alpha: 0.07),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  badgeText,
                  style: AppTypography.ui(
                    fontSize: 9,
                    fontWeight: FontWeight.w900,
                    color: isPopular ? Colors.white : luxuryMuted,
                    letterSpacing: 0.6,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // Compact Price Row
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                price,
                style: AppTypography.ui(
                  fontSize: isMobile ? 26 : 30,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                period,
                style: AppTypography.ui(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: luxuryMuted,
                ),
              ),
            ],
          ),

          const SizedBox(height: 6),

          Text(
            desc,
            style: AppTypography.ui(
              fontSize: 12,
              color: const Color(0xFFBAC0D6),
              height: 1.35,
            ),
          ),

          const SizedBox(height: 12),
          Divider(color: Colors.white.withValues(alpha: 0.08), height: 1),
          const SizedBox(height: 12),

          // Tight 3-item checklist
          ...features.map(
            (feat) => Padding(
              padding: const EdgeInsets.only(bottom: 7),
              child: Row(
                children: [
                  Icon(
                    Icons.check_circle_rounded,
                    size: 13.5,
                    color: isPopular ? luxuryCoralRose : luxuryVoltEmerald,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      feat,
                      style: AppTypography.ui(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          if (isDesktop) ...[
            const Spacer(),
            const SizedBox(height: 10),
          ] else
            const SizedBox(height: 10),

          ArenaInteractiveButton(
            label: ctaText,
            onTap: onTap,
            isPrimary: isPopular,
            isFullWidth: true,
            borderRadius: BorderRadius.circular(10),
            fontSize: 12.5,
            padding: const EdgeInsets.symmetric(vertical: 11),
          ),
        ],
      ),
    );
  }

  // ========================================================================
  // 8. AFTER-HOURS ACCESS GUIDE (MALL CLOSED? HOW TO ENTER)
  // ========================================================================
  Widget _buildNightAccessSection(BuildContext context) {
    return Container(
      key: _locationKey,
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 70),
      child: Column(
        children: [
          _buildSectionHeader(
            tag: '3 DAMANSARA MALL • 24/7 ENTRANCE',
            title: 'Mall Closed at Midnight? Here’s How To Enter',
            subtitle:
                '3 Damansara Mall retail gates lock at 10 PM, but our arena is 100% open 24/7 via the dedicated car park express lifts.',
          ),
          const SizedBox(height: 48),

          Container(
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: luxuryCard,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.08),
              ),
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isDesktop = constraints.maxWidth >= 840;
                return isDesktop
                    ? Row(
                        children: [
                          Expanded(
                            child: _buildAccessStep(
                              icon: Icons.directions_car_rounded,
                              stepNum: 'STEP 1',
                              title: 'Park at Basement P2',
                              desc: 'Enter via Jalan SS 20/27. Park near Green Zone Pillar B12.',
                            ),
                          ),
                          Container(
                            width: 1,
                            height: 100,
                            color: Colors.white.withValues(alpha: 0.08),
                            margin: const EdgeInsets.symmetric(horizontal: 20),
                          ),
                          Expanded(
                            child: _buildAccessStep(
                              icon: Icons.elevator_rounded,
                              stepNum: 'STEP 2',
                              title: 'Take Lift Lobby B',
                              desc: 'Operates 24/7. Press button Level 2 (Sports & Entertainment wing).',
                            ),
                          ),
                          Container(
                            width: 1,
                            height: 100,
                            color: Colors.white.withValues(alpha: 0.08),
                            margin: const EdgeInsets.symmetric(horizontal: 20),
                          ),
                          Expanded(
                            child: _buildAccessStep(
                              icon: Icons.qr_code_scanner_rounded,
                              stepNum: 'STEP 3',
                              title: 'Scan QR at Turnstile',
                              desc: 'JOMNITTAKU neon logo is right in front. Scan and play!',
                            ),
                          ),
                        ],
                      )
                    : Column(
                        children: [
                          _buildAccessStep(
                            icon: Icons.directions_car_rounded,
                            stepNum: 'STEP 1',
                            title: 'Park at Basement P2',
                            desc: 'Enter via Jalan SS 20/27. Park near Green Zone Pillar B12.',
                          ),
                          const SizedBox(height: 20),
                          _buildAccessStep(
                            icon: Icons.elevator_rounded,
                            stepNum: 'STEP 2',
                            title: 'Take Lift Lobby B',
                            desc: 'Operates 24/7. Press button Level 2 (Sports wing).',
                          ),
                          const SizedBox(height: 20),
                          _buildAccessStep(
                            icon: Icons.qr_code_scanner_rounded,
                            stepNum: 'STEP 3',
                            title: 'Scan QR at Turnstile',
                            desc: 'JOMNITTAKU neon logo is right in front. Scan and play!',
                          ),
                        ],
                      );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAccessStep({
    required IconData icon,
    required String stepNum,
    required String title,
    required String desc,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 20, color: luxuryVoltEmerald),
            const SizedBox(width: 8),
            Text(
              stepNum,
              style: AppTypography.ui(
                fontSize: 10,
                fontWeight: FontWeight.w900,
                color: luxuryVoltEmerald,
                letterSpacing: 0.8,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          title,
          style: AppTypography.ui(
            fontSize: 15,
            fontWeight: FontWeight.w800,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          desc,
          style: AppTypography.ui(
            fontSize: 12.5,
            color: luxuryMuted,
            height: 1.45,
          ),
        ),
      ],
    );
  }

  // ========================================================================
  // 9. FINAL HIGH-VOLTAGE CTA SECTION
  // ========================================================================
  Widget _buildFinalCtaSection(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 40, vertical: 40),
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 56),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF1E1428),
            Color(0xFF16192E),
            luxuryCard,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.1),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.35),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Center(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              decoration: BoxDecoration(
                color: luxuryCoralRose.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '⚡ READY FOR YOUR FIRST SMASH?',
                style: AppTypography.ui(
                  fontSize: 11,
                  fontWeight: FontWeight.w900,
                  color: luxuryCoralRose,
                  letterSpacing: 0.8,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Your Table Is Waiting.\nUnlock The Gates In 30 Seconds.',
              textAlign: TextAlign.center,
              style: AppTypography.ui(
                fontSize: 34,
                fontWeight: FontWeight.w900,
                color: Colors.white,
                height: 1.2,
              ),
            ),
            const SizedBox(height: 14),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 620),
              child: Text(
                'No membership required. Walk in right now at Level 2, 3 Damansara Mall, or dive into our live arena dashboard.',
                textAlign: TextAlign.center,
                style: AppTypography.ui(
                  fontSize: 14,
                  color: const Color(0xFFBAC0D6),
                  height: 1.5,
                ),
              ),
            ),
            const SizedBox(height: 32),
            Wrap(
              spacing: 16,
              runSpacing: 12,
              alignment: WrapAlignment.center,
              children: [
                SoftHoverButton(
                  onTap: widget.onWalkInTap,
                  builder: (context, isHovered) {
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 160),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 28,
                        vertical: 16,
                      ),
                      decoration: BoxDecoration(
                        color: isHovered ? const Color(0xFF10B981) : const Color(0xFF0F172A),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: const Color(0xFF10B981).withValues(alpha: isHovered ? 1.0 : 0.65),
                          width: 1.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.35),
                            blurRadius: 10,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Text(
                        'Unlock Instant QR Access (RM17) →',
                        style: AppTypography.ui(
                          fontSize: 14,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                        ),
                      ),
                    );
                  },
                ),
                MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: GestureDetector(
                    onTap: widget.onLaunchHub,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 16,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.4),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.2),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.dashboard_rounded,
                            size: 16,
                            color: luxuryElectricCyan,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Launch Arena Command Hub',
                            style: AppTypography.ui(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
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

  // ========================================================================
  // 10. FOOTER
  // ========================================================================
  // ========================================================================
  // PROFESSIONAL MODERN FOOTER SECTION (Responsive Desktop, Tablet & Mobile)
  // ========================================================================
  Widget _buildFooter(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth >= 960;
        final isTablet = constraints.maxWidth >= 640 && constraints.maxWidth < 960;
        final isMobile = constraints.maxWidth < 640;

        return Container(
          padding: EdgeInsets.symmetric(
            horizontal: isDesktop ? 40 : 20,
            vertical: isDesktop ? 60 : 36,
          ),
          decoration: BoxDecoration(
            color: const Color(0xFF07080C),
            border: Border(
              top: BorderSide(
                color: Colors.white.withValues(alpha: 0.08),
                width: 1,
              ),
            ),
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1240),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. Top Brand & Live Status Row
                  _buildFooterTopRow(context, isMobile: isMobile),
                  const SizedBox(height: 36),
                  Divider(color: Colors.white.withValues(alpha: 0.08)),
                  const SizedBox(height: 36),

                  // 2. Navigation Columns (4 Columns on Desktop, 2x2 on Tablet, Stacked on Mobile)
                  if (isDesktop)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 32, child: _buildFooterBrandBio(context)),
                        const SizedBox(width: 40),
                        Expanded(flex: 22, child: _buildFooterCol('ARENA EXPERIENCE', [
                          '10 ITTF Olympic Courts',
                          'Smart Robot Dispensers (DHS 3★)',
                          '60 FPS AI Optical Radar HUD',
                          'Midnight Smashing (12 AM – 8 AM)',
                          'Climate & ITTF Lighting (23°C / 480 Lux)',
                          '3 Damansara Mall Access Guide',
                        ])),
                        const SizedBox(width: 24),
                        Expanded(flex: 22, child: _buildFooterCol('PASSES & ACCESS', [
                          'Instant Single Pass (RM17)',
                          'Unlimited VIP Pass (RM27/mo)',
                          'Midnight Chill (50% Off)',
                          'Turnstile Dynamic QR Code',
                          'Student & Corporate Sparring',
                          'Carbon Racket Dispensary',
                        ])),
                        const SizedBox(width: 24),
                        Expanded(flex: 26, child: _buildFooterCol('SAFETY & 24/7 SUPPORT', [
                          '0.3s Optical Turnstiles',
                          'Anti-Tailgating Sensor Mesh',
                          'Automated Fire Fall-Open System',
                          '24/7 WhatsApp Hotline: +60 12-888 9247',
                          'Level 2, 3 Damansara Mall (P2 Lifts)',
                          'Live Arena Operations Center',
                        ])),
                      ],
                    )
                  else if (isTablet)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildFooterBrandBio(context),
                        const SizedBox(height: 32),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: _buildFooterCol('ARENA EXPERIENCE', [
                              '10 ITTF Olympic Courts',
                              'Smart Robot Dispensers',
                              '60 FPS AI Optical Radar HUD',
                              'Midnight Smashing (12 AM – 8 AM)',
                              '3 Damansara Mall Access Guide',
                            ])),
                            const SizedBox(width: 24),
                            Expanded(child: _buildFooterCol('PASSES & ACCESS', [
                              'Instant Single Pass (RM17)',
                              'Unlimited VIP Pass (RM27/mo)',
                              'Midnight Chill (50% Off)',
                              'Dynamic QR Code Access',
                              'Carbon Racket Dispensary',
                            ])),
                          ],
                        ),
                        const SizedBox(height: 28),
                        _buildFooterCol('SAFETY & 24/7 SUPPORT', [
                          '0.3s Optical Turnstiles & Anti-Tailgating',
                          'Automated Fire Fall-Open System',
                          'WhatsApp Hotline: +60 12-888 9247',
                          'Level 2, 3 Damansara Mall (P2 Direct Lifts)',
                        ]),
                      ],
                    )
                  else
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildFooterBrandBio(context),
                        const SizedBox(height: 28),
                        _buildFooterCol('ARENA EXPERIENCE', [
                          '10 ITTF Olympic Courts',
                          'Smart Robot Dispensers',
                          '60 FPS AI Optical Radar HUD',
                          'Midnight Smashing (12 AM – 8 AM)',
                        ]),
                        const SizedBox(height: 24),
                        _buildFooterCol('PASSES & ACCESS', [
                          'Instant Single Pass (RM17)',
                          'Unlimited VIP Pass (RM27/mo)',
                          'Midnight Chill (50% Off)',
                          'Dynamic QR Turnstile Code',
                        ]),
                        const SizedBox(height: 24),
                        _buildFooterCol('SAFETY & 24/7 SUPPORT', [
                          '0.3s Optical Turnstiles',
                          'WhatsApp Hotline: +60 12-888 9247',
                          'Level 2, 3 Damansara Mall (P2 Lifts)',
                        ]),
                      ],
                    ),

                  const SizedBox(height: 44),
                  Divider(color: Colors.white.withValues(alpha: 0.08)),
                  const SizedBox(height: 24),

                  // 3. Bottom Legal, Copyright & Venue Telemetry Bar
                  _buildFooterBottomBar(context, isMobile: isMobile),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildFooterTopRow(BuildContext context, {required bool isMobile}) {
    return isMobile
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildFooterBrandTag(),
              const SizedBox(height: 16),
              _buildFooterLiveTelemetryBadge(),
            ],
          )
        : Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildFooterBrandTag(),
              Row(
                children: [
                  _buildFooterLiveTelemetryBadge(),
                  const SizedBox(width: 16),
                  SoftHoverButton(
                    onTap: () {
                      _scrollController.animateTo(
                        0,
                        duration: const Duration(milliseconds: 600),
                        curve: Curves.easeInOutCubic,
                      );
                    },
                    builder: (context, isHovered) {
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 160),
                        curve: Curves.easeOutCubic,
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color: isHovered
                              ? Colors.white.withValues(alpha: 0.12)
                              : Colors.white.withValues(alpha: 0.06),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Back to Top',
                              style: AppTypography.ui(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(width: 6),
                            const Icon(
                              Icons.arrow_upward_rounded,
                              size: 14,
                              color: Colors.white,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          );
  }

  Widget _buildFooterBrandTag() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: luxuryCoralRose.withValues(alpha: 0.15),
            border: Border.all(
              color: luxuryCoralRose.withValues(alpha: 0.4),
              width: 1.5,
            ),
          ),
          child: ClipOval(
            child: Image.asset(
              'assets/images/company_logo.png',
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Text(
                  'JOMNITTAKU',
                  style: AppTypography.ui(
                    fontSize: 16,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: luxuryCoralRose.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(5),
                    border: Border.all(
                      color: luxuryCoralRose.withValues(alpha: 0.35),
                      width: 1,
                    ),
                  ),
                  child: Text(
                    '24/7 UNMANNED',
                    style: AppTypography.ui(
                      fontSize: 9.5,
                      fontWeight: FontWeight.w900,
                      color: luxuryCoralRose,
                      letterSpacing: 0.4,
                    ),
                  ),
                ),
              ],
            ),
            Text(
              'NO MAN SHOW • 3 DAMANSARA (LEVEL 2)',
              style: AppTypography.ui(
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                color: luxuryMuted,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildFooterLiveTelemetryBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: luxuryVoltEmerald.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: luxuryVoltEmerald.withValues(alpha: 0.28),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: luxuryVoltEmerald,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: luxuryVoltEmerald,
                  blurRadius: 8,
                  spreadRadius: 1,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          const SizedBox.shrink(),
        ],
      ),
    );
  }

  Widget _buildFooterBrandBio(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Midnight Smashes.\nZero Staff.',
          style: AppTypography.ui(
            fontSize: 22,
            fontWeight: FontWeight.w900,
            color: Colors.white,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Malaysia’s 1st fully autonomous, 24/7 smart table tennis arena. 10 ITTF Olympic tables, smart ball dispensers, 60 FPS AI smash radar, and zero receptionist friction.',
          style: AppTypography.ui(
            fontSize: 13,
            color: const Color(0xFF94A3B8),
            height: 1.55,
          ),
        ),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.04),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.08),
              width: 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.local_parking_rounded,
                size: 16,
                color: luxuryCoralRose,
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  '3 Damansara Mall • Direct P2 Lift Access 24/7',
                  style: AppTypography.ui(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: Colors.white70,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFooterCol(String title, List<String> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTypography.ui(
            fontSize: 11,
            fontWeight: FontWeight.w900,
            color: luxuryCoralRose,
            letterSpacing: 0.8,
          ),
        ),
        const SizedBox(height: 16),
        ...items.map(
          (item) => Padding(
            padding: const EdgeInsets.only(bottom: 11),
            child: SoftHoverButton(
              onTap: () {},
              builder: (context, isHovered) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 160),
                  curve: Curves.easeOutCubic,
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                  decoration: BoxDecoration(
                    color: isHovered
                        ? Colors.white.withValues(alpha: 0.06)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    item,
                    style: AppTypography.ui(
                      fontSize: 12.5,
                      fontWeight: isHovered ? FontWeight.w600 : FontWeight.w500,
                      color: isHovered ? Colors.white : const Color(0xFF94A3B8),
                      height: 1.3,
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFooterBottomBar(BuildContext context, {required bool isMobile}) {
    return isMobile
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '© 2026 JOMNITTAKU SDN. BHD. (Company No. 202601004829). All rights reserved.',
                style: AppTypography.ui(
                  fontSize: 11.5,
                  color: luxuryMuted,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 16,
                runSpacing: 8,
                children: [
                  _buildFooterLegalLink('Privacy Policy'),
                  _buildFooterLegalLink('Terms of Service'),
                  _buildFooterLegalLink('Venue Safety & ITTF Standards'),
                ],
              ),
            ],
          )
        : Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '© 2026 JOMNITTAKU SDN. BHD. (Company No. 202601004829). All rights reserved.',
                style: AppTypography.ui(
                  fontSize: 11.5,
                  color: luxuryMuted,
                ),
              ),
              Row(
                children: [
                  _buildFooterLegalLink('Privacy Policy'),
                  _buildLegalDot(),
                  _buildFooterLegalLink('Terms of Service'),
                  _buildLegalDot(),
                  _buildFooterLegalLink('Venue Safety & ITTF Standards'),
                  _buildLegalDot(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: luxuryVoltEmerald.withValues(alpha: 0.10),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                        color: luxuryVoltEmerald.withValues(alpha: 0.25),
                        width: 1,
                      ),
                    ),
                    child: Text(
                      'Uptime 99.98%',
                      style: AppTypography.ui(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        color: luxuryVoltEmerald,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          );
  }

  Widget _buildLegalDot() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Text(
        '•',
        style: AppTypography.ui(
          fontSize: 12,
          color: luxuryMuted.withValues(alpha: 0.5),
        ),
      ),
    );
  }

  Widget _buildFooterLegalLink(String title) {
    return SoftHoverButton(
      onTap: () {},
      builder: (context, isHovered) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
          decoration: BoxDecoration(
            color: isHovered
                ? Colors.white.withValues(alpha: 0.05)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            title,
            style: AppTypography.ui(
              fontSize: 11.5,
              fontWeight: isHovered ? FontWeight.w600 : FontWeight.normal,
              color: isHovered ? Colors.white : luxuryMuted,
            ),
          ),
        );
      },
    );
  }

  // ========================================================================
  // REUSABLE SECTION HEADER
  // ========================================================================
  Widget _buildSectionHeader({
    required String tag,
    required String title,
    required String subtitle,
  }) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: luxuryCoralRose.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            tag,
            style: AppTypography.ui(
              fontSize: 10.5,
              fontWeight: FontWeight.w900,
              color: luxuryCoralRose,
              letterSpacing: 0.8,
            ),
          ),
        ),
        const SizedBox(height: 14),
        Text(
          title,
          textAlign: TextAlign.center,
          style: AppTypography.ui(
            fontSize: 30,
            fontWeight: FontWeight.w900,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 10),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 620),
          child: Text(
            subtitle,
            textAlign: TextAlign.center,
            style: AppTypography.ui(
              fontSize: 14,
              color: const Color(0xFFBAC0D6),
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }
}

// ============================================================================
// LUXURY INTERACTIVE HOVER BUTTON
// Smooth, tactile hover transition into a satisfying, luminous contrasting color
// ============================================================================
class ArenaInteractiveButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  final bool isPrimary;
  final bool isFullWidth;
  final IconData? icon;
  final double? fontSize;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;
  final Color? normalColor;
  final Color? hoverColor;
  final Color? normalTextColor;
  final Color? hoverTextColor;

  const ArenaInteractiveButton({
    super.key,
    required this.label,
    required this.onTap,
    this.isPrimary = true,
    this.isFullWidth = false,
    this.icon,
    this.fontSize,
    this.padding,
    this.borderRadius,
    this.normalColor,
    this.hoverColor,
    this.normalTextColor,
    this.hoverTextColor,
  });

  @override
  State<ArenaInteractiveButton> createState() => _ArenaInteractiveButtonState();
}

class _ArenaInteractiveButtonState extends State<ArenaInteractiveButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final br = widget.borderRadius ?? BorderRadius.circular(10);

    // Primary: Signature Warm Coral (#FF5C38) -> Electric Golden Amber (#FFB800) with dark obsidian text (#0A0B10)
    // Secondary: Dark Glass White (0.08) -> Pure Luminous White (#FFFFFF) with dark obsidian text (#0A0B10)
    final Color defaultNormalColor = widget.isPrimary
        ? const Color(0xFFFF5C38)
        : Colors.white.withValues(alpha: 0.08);

    final Color defaultHoverColor = widget.isPrimary
        ? const Color(0xFFFF7050)
        : Colors.white;

    final Color bgColor = _isHovered
        ? (widget.hoverColor ?? defaultHoverColor)
        : (widget.normalColor ?? defaultNormalColor);

    const Color defaultNormalTextColor = Colors.white;
    final Color defaultHoverTextColor = widget.isPrimary
        ? Colors.white
        : const Color(0xFF0A0B10);

    final Color textColor = _isHovered
        ? (widget.hoverTextColor ?? defaultHoverTextColor)
        : (widget.normalTextColor ?? defaultNormalTextColor);

    final Border? border = widget.isPrimary
        ? null
        : Border.all(
            color: _isHovered ? Colors.white : Colors.white.withValues(alpha: 0.25),
            width: 1,
          );

    final List<BoxShadow> shadows = widget.isPrimary
        ? [
            BoxShadow(
              color: _isHovered
                  ? const Color(0xFFFF5C38).withValues(alpha: 0.22)
                  : const Color(0xFFFF5C38).withValues(alpha: 0.16),
              blurRadius: _isHovered ? 12 : 8,
              spreadRadius: 0,
              offset: const Offset(0, 4),
            ),
          ]
        : [
            if (_isHovered)
              BoxShadow(
                color: Colors.white.withValues(alpha: 0.35),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
          ];

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: InkWell(
        onTap: widget.onTap,
        onHover: (hovering) {
          if (_isHovered != hovering) {
            setState(() => _isHovered = hovering);
          }
        },
        borderRadius: br,
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        hoverColor: Colors.transparent,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOutCubic,
          width: widget.isFullWidth ? double.infinity : null,
          padding: widget.padding ?? const EdgeInsets.symmetric(horizontal: 22, vertical: 13),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: br,
            border: border,
            boxShadow: shadows,
          ),
          child: Row(
            mainAxisSize: widget.isFullWidth ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget.icon != null) ...[
                Icon(
                  widget.icon,
                  size: (widget.fontSize ?? 14) + 1,
                  color: textColor,
                ),
                const SizedBox(width: 6),
              ],
              Text(
                widget.label,
                textAlign: TextAlign.center,
                style: AppTypography.ui(
                  fontSize: widget.fontSize ?? 14,
                  fontWeight: FontWeight.w800,
                  color: textColor,
                  letterSpacing: 0.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

