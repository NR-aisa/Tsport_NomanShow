import 'package:confetti/confetti.dart';
import '../../../core/session/app_session.dart';
import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme_controller.dart';
import '../../../core/navigation/app_navigator.dart';
import '../../../shared/widgets/tactile_button.dart';
import '../../../shared/widgets/jomnittaku_nav_bar.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/widgets/arena_widgets.dart';

class GamificationPathScreen extends StatefulWidget {
  const GamificationPathScreen({super.key});

  @override
  State<GamificationPathScreen> createState() => _GamificationPathScreenState();
}

class _GamificationPathScreenState extends State<GamificationPathScreen> with TickerProviderStateMixin {
  int _activeNavTab = 0; // 0 = Path, 1 = Quests, 2 = Practice

  // Animation for bouncing active node
  late AnimationController _bounceController;
  late Animation<double> _bounceAnimation;

  // Animation for pulsing glow ring
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  // Chest open state
  bool _chestOpened = false;
  bool _questClaimed = false;
  late final ConfettiController _confettiController;

  @override
  void initState() {
    _confettiController = ConfettiController(duration: const Duration(seconds: 2));
    super.initState();
    _bounceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);

    _bounceAnimation = Tween<double>(begin: 0, end: -8).animate(
      CurvedAnimation(parent: _bounceController, curve: Curves.easeInOut),
    );

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.25).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _confettiController.dispose();
    _bounceController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  void _onChestTap() {
    setState(() => _chestOpened = true);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.stars_rounded, color: AppColors.xpGold, size: 28),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '🎉 CHEST UNLOCKED: +200 XP REWARD!',
                    style: AppTypography.ui(fontWeight: FontWeight.w900, color: Colors.white, fontSize: 13),
                  ),
                  Text(
                    'Daily Quest complete. Balance updated to 1,440 XP.',
                    style: AppTypography.ui(color: Colors.white70, fontSize: 11),
                  ),
                ],
              ),
            ),
          ],
        ),
        backgroundColor: AppColors.ittfTableBorder,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        duration: const Duration(seconds: 4),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ThemeScope(
      builder: (context, isDark) {
        return Scaffold(
          backgroundColor: isDark ? const Color(0xFF080A0F) : AppColors.lightCanvasBg,
          body: Stack(
            children: [
              if (isDark)
                Positioned.fill(
                  child: IgnorePointer(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          center: const Alignment(0.0, -0.15),
                          radius: 0.85,
                          colors: [
                            const Color(0xFF10B981).withValues(alpha: 0.06),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ArenaBackdrop(
                child: SafeArea(
            bottom: false,
            child: Column(
              children: [
                // TOP STATUS BAR (Duolingo Style: Streak, Points, Battery)
                _buildTopStatusBar(isDark),

                // SUB-NAV TABS: Path | Quests | Practice
                _buildSubNavSelector(isDark),

                // MAIN CONTENT BODY
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    child: _buildCurrentTabContent(),
                  ),
                ),

                // BOTTOM DOCK (Tab 4: The Winding Path)
                const JomnittakuNavBar(activeIndex: 4),
              ],
            ),
                ),
              ),
              // Phase 6 celebration layer — milestones only (quest claim).
              Align(
                alignment: Alignment.topCenter,
                child: ConfettiWidget(
                  confettiController: _confettiController,
                  blastDirectionality: BlastDirectionality.explosive,
                  emissionFrequency: 0.05,
                  numberOfParticles: 28,
                  gravity: 0.25,
                  shouldLoop: false,
                  colors: const [
                    AppColors.voltLime,
                    AppColors.radiantGold,
                    Colors.white,
                    AppColors.ittfTableSurface,
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTopStatusBar(bool isDark) {
    final barBg = isDark ? AppColors.darkObsidianElevated : Colors.white;
    final pillBg = isDark ? AppColors.paddleBlack : AppColors.lightCanvasBg;
    final borderColor = isDark ? AppColors.paddleBlack : AppColors.lightBorder;
    final textColor = isDark ? Colors.white : AppColors.slate900;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: barBg,
        border: Border(bottom: BorderSide(color: borderColor, width: 1.5)),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Profile avatar
            GestureDetector(
              onTap: () => AppNavigator.toProfile(context),
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: pillBg,
                  shape: BoxShape.circle,
                  border: Border.all(color: isDark ? AppColors.slate600 : AppColors.slate300, width: 1.5),
                ),
                child: ClipOval(
                  child: Image.asset(
                    AppSession.avatarAsset,
                    width: 36,
                    height: 36,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),

            // Flag / Branch
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: pillBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Text('🇲🇾', style: TextStyle(fontSize: 14)),
                  const SizedBox(width: 4),
                  Text(
                    '3 Damansara',
                    style: AppTypography.ui(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      color: textColor,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),

            // Streak Flame (🔥 5 Days)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: pillBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.local_fire_department_rounded, color: AppColors.radiantGold, size: 18),
                  const SizedBox(width: 4),
                  Text(
                    '5',
                    style: AppTypography.ui(
                      fontSize: 12,
                      fontWeight: FontWeight.w900,
                      color: AppColors.radiantGold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),

            // XP Balance (★ 1,240)
            GestureDetector(
              onTap: () => AppNavigator.toXpStore(context),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: pillBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.star_rounded, color: AppColors.xpGold, size: 18),
                    const SizedBox(width: 4),
                    Text(
                      '1,240',
                      style: AppTypography.ui(
                        fontSize: 12,
                        fontWeight: FontWeight.w900,
                        color: AppColors.xpGold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 8),

            // Energy Battery
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: pillBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.bolt_rounded, color: AppColors.electricCrimson, size: 18),
                  const SizedBox(width: 2),
                  Text(
                    '25',
                    style: AppTypography.ui(
                      fontSize: 12,
                      fontWeight: FontWeight.w900,
                      color: AppColors.electricCrimson,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSubNavSelector(bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      color: isDark ? AppColors.darkObsidianElevated : AppColors.lightCanvasBg,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: isDark ? AppColors.paddleBlack : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isDark ? AppColors.paddleBlack : AppColors.lightBorder),
        ),
        child: Row(
          children: [
            _buildSubTabItem(0, 'The Path', Icons.alt_route_rounded, isDark),
            _buildSubTabItem(1, 'Quests & Chests', Icons.inventory_2_rounded, isDark),
            _buildSubTabItem(2, 'Skill Drills', Icons.fitness_center_rounded, isDark),
          ],
        ),
      ),
    );
  }

  Widget _buildSubTabItem(int index, String title, IconData icon, bool isDark) {
    final isSelected = _activeNavTab == index;
    final unselectedColor = isDark ? AppColors.slate400 : AppColors.slate500;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _activeNavTab = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.voltLime : Colors.transparent,
            borderRadius: BorderRadius.circular(16),
            boxShadow: isSelected
                ? [
                    const BoxShadow(
                      color: AppColors.voltLime,
                      offset: Offset(0, 3),
                      blurRadius: 0,
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 14, color: isSelected ? Colors.white : unselectedColor),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.ui(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: isSelected ? Colors.white : unselectedColor,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCurrentTabContent() {
    switch (_activeNavTab) {
      case 0:
        return _buildThePathView();
      case 1:
        return _buildQuestsView();
      case 2:
        return _buildPracticeView();
      default:
        return _buildThePathView();
    }
  }

  // ==========================================
  // TAB 1: THE WINDING PROGRESSION PATH VIEW
  // ==========================================
  Widget _buildThePathView() {
    return LayoutBuilder(
      key: const ValueKey('path_view'),
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth >= 860;
        final pathColumn = Column(
        children: [
          // Section 3 Unit Banner (From Duolingo Image 1)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              // Phase 7 (user-directed): the Duolingo terracotta orange is
              // replaced with an always-dark premium slate — adult, sporty,
              // and the white headline reads on it in both themes.
              color: AppColors.surfaceDark,
              borderRadius: BorderRadius.circular(12),
              boxShadow: AppColors.cardShadow,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'SECTION 3 · DIVISION 1',
                        style: AppTypography.ui(
                          fontSize: 11,
                          fontWeight: FontWeight.w900,
                          color: Colors.white70,
                          letterSpacing: 0.8,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'ROAD TO PLATINUM DIVISION',
                        style: AppTypography.ui(
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          letterSpacing: -0.3,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(Icons.menu_book_rounded, color: Colors.white, size: 22),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),

          // Winding S-Curve Nodes Tree
          Stack(
            alignment: Alignment.center,
            children: [
              // Trophy Medallion (Phase 7 — replaced the Duolingo bear mascot)
              Positioned(
                right: 14,
                top: 140,
                child: Column(
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: AppColors.paddleBlack,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.radiantGold, width: 1.5),
                      ),
                      child: const Center(
                        // Phase 7 (user-directed): the cartoon bear mascot is
                        // replaced with a championship trophy medallion.
                        child: Icon(Icons.emoji_events_rounded, color: AppColors.radiantGold, size: 40),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'BOSS GATE',
                      style: AppTypography.ui(
                        fontSize: 8,
                        fontWeight: FontWeight.w900,
                        color: AppColors.textSecondary,
                        letterSpacing: 1.0,
                      ),
                    ),
                  ],
                ),
              ),

              // The Linear/Curved Nodes Column
              Column(
                children: [
                  // NODE 1: COMPLETED (Green checkmark)
                  _buildCompletedNode('01. Warmup Match', xOffset: -40),
                  const SizedBox(height: 18),

                  // NODE 2: CURRENT ACTIVE (Bouncing Orange Star with Tooltip)
                  _buildActiveBouncingNode('02. 200 XP Challenge', xOffset: 20),
                  const SizedBox(height: 24),

                  // NODE 3: LOCKED CHEST MILESTONE
                  _buildChestNode(xOffset: -30),
                  const SizedBox(height: 20),

                  // NODE 4: LOCKED (3-Day Streak Gate)
                  _buildLockedNode('03. 3-Day Venue Streak', xOffset: 30),
                  const SizedBox(height: 20),

                  // NODE 5: LOCKED (Division Promotion Boss)
                  _buildLockedNode('04. Division Boss Gate', xOffset: -20),
                  const SizedBox(height: 20),

                  // NODE 6: LOCKED (Play The Champion)
                  _buildCrownNode(xOffset: 0),
                  const SizedBox(height: 24),

                  // Next-goal CTA — the Path never ends in empty space.
                  Container(
                    width: 320,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.obsidianCard,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.obsidianBorder),
                    ),
                    child: Column(
                      children: [
                        Text('NEXT GOAL · DIVISION BOSS GATE',
                            style: AppTypography.ui(fontSize: 10, fontWeight: FontWeight.w900, color: AppColors.textSecondary, letterSpacing: 0.8)),
                        const SizedBox(height: 6),
                        Text('Win 2 more matches to unlock the boss gate.',
                            textAlign: TextAlign.center,
                            style: AppTypography.ui(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                        const SizedBox(height: 12),
                        GestureDetector(
                          onTap: () => AppNavigator.toTables(context),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                            decoration: BoxDecoration(color: AppColors.actionBlue, borderRadius: BorderRadius.circular(12)),
                            child: Text('Find a match →',
                                style: AppTypography.ui(fontSize: 12, fontWeight: FontWeight.w900, color: Colors.white)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ],
          ),
        ],
      );

        if (!isDesktop) {
          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: pathColumn,
          );
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1240),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 58,
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: const Color(0xFF151821),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
                      ),
                      child: pathColumn,
                    ),
                  ),
                  const SizedBox(width: 24),
                  Expanded(
                    flex: 42,
                    child: _buildDesktopPathSidebar(context),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildDesktopPathSidebar(BuildContext context) {
    const cardBg = Color(0xFF151821);
    final borderCol = Colors.white.withValues(alpha: 0.08);
    const emerald = Color(0xFF10B981);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: cardBg,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: emerald.withValues(alpha: 0.35)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: emerald.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      'ACTIVE NODE • 02',
                      style: AppTypography.ui(fontSize: 10, fontWeight: FontWeight.w800, color: emerald, letterSpacing: 0.6),
                    ),
                  ),
                  Text(
                    '+200 XP',
                    style: AppTypography.ui(fontSize: 12, fontWeight: FontWeight.w900, color: const Color(0xFFF59E0B)),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                '200 XP Challenge Match',
                style: AppTypography.ui(fontSize: 18, fontWeight: FontWeight.w900, color: Colors.white),
              ),
              const SizedBox(height: 6),
              Text(
                'Play a ranked 1v1 set at 3 Damansara (Level 2) to unlock the Loot Chest and advance toward Platinum.',
                style: AppTypography.ui(fontSize: 12.5, color: const Color(0xFF8A94A6), height: 1.45),
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Matchmaking queued for 02. 200 XP Challenge!'),
                        backgroundColor: emerald,
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF090B10),
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  child: Text(
                    'Start Match (+200 XP) →',
                    style: AppTypography.ui(fontSize: 13, fontWeight: FontWeight.w900, color: const Color(0xFF090B10)),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: cardBg,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: borderCol),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'PLATINUM DIVISION PROGRESS',
                style: AppTypography.ui(fontSize: 10.5, fontWeight: FontWeight.w800, color: const Color(0xFF8A94A6), letterSpacing: 0.7),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('1,240 / 1,500 XP', style: AppTypography.ui(fontSize: 16, fontWeight: FontWeight.w900, color: Colors.white)),
                  Text('83%', style: AppTypography.ui(fontSize: 13, fontWeight: FontWeight.w800, color: emerald)),
                ],
              ),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: const LinearProgressIndicator(
                  value: 0.83,
                  minHeight: 7,
                  backgroundColor: Color(0xFF1E2433),
                  valueColor: AlwaysStoppedAnimation<Color>(emerald),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1B2030),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('5 Days', style: AppTypography.ui(fontSize: 14, fontWeight: FontWeight.w900, color: Colors.white)),
                          Text('Venue Streak', style: AppTypography.ui(fontSize: 11, color: const Color(0xFF8A94A6))),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1B2030),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('25 Energy', style: AppTypography.ui(fontSize: 14, fontWeight: FontWeight.w900, color: Colors.white)),
                          Text('Ready to Play', style: AppTypography.ui(fontSize: 11, color: const Color(0xFF8A94A6))),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: cardBg,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: borderCol),
          ),
          child: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: const Color(0xFFF59E0B).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.emoji_events_rounded, size: 19, color: Color(0xFFF59E0B)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('NEXT: 04. Division Boss Gate', style: AppTypography.ui(fontSize: 13, fontWeight: FontWeight.w800, color: Colors.white)),
                    Text('Unlocks Champion Arena (RM 200+)', style: AppTypography.ui(fontSize: 11.5, color: const Color(0xFF8A94A6))),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCompletedNode(String title, {required double xOffset}) {
    return Transform.translate(
      offset: Offset(xOffset, 0),
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: const BoxDecoration(
              color: AppColors.voltLime,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.voltLime,
                  offset: Offset(0, 5),
                  blurRadius: 0,
                ),
              ],
            ),
            child: const Center(
              child: Icon(Icons.check_rounded, color: Colors.white, size: 34),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            title,
            style: AppTypography.ui(fontSize: 10, fontWeight: FontWeight.w800, color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }

  Widget _buildActiveBouncingNode(String title, {required double xOffset}) {
    return Transform.translate(
      offset: Offset(xOffset, 0),
      child: Column(
        children: [
          // Speech Bubble Tooltip ("Start Challenge!")
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.paddleBlack,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.slate600, width: 1.5),
            ),
            child: Text(
              'START MATCH · +200 XP',
              style: AppTypography.ui(
                fontSize: 10,
                fontWeight: FontWeight.w900,
                color: AppColors.radiantGold,
                letterSpacing: 0.5,
              ),
            ),
          ),
          const SizedBox(height: 8),

          // Bouncing Animated Star Node
          AnimatedBuilder(
            animation: _bounceAnimation,
            builder: (_, child) => Transform.translate(
              offset: Offset(0, _bounceAnimation.value),
              child: child,
            ),
            child: GestureDetector(
              onTap: () => AppNavigator.toChallengeBoard(context),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Pulsing Glow Ring
                  AnimatedBuilder(
                    animation: _pulseAnimation,
                    builder: (_, child) => Container(
                      width: 82 * _pulseAnimation.value,
                      height: 82 * _pulseAnimation.value,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.ittfTableSurface.withValues(alpha: 0.15),
                      ),
                    ),
                  ),

                  // 3D Extruded Orange Node
                  Container(
                    width: 72,
                    height: 72,
                    decoration: const BoxDecoration(
                      // Phase 7 (user-directed): adult championship blue
                      // instead of the Duolingo gold/orange star node.
                      color: AppColors.ittfTableSurface,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.ittfTableBlue,
                          offset: Offset(0, 6),
                          blurRadius: 0,
                        ),
                      ],
                    ),
                    child: const Center(
                      child: Icon(Icons.sports_tennis_rounded, color: Colors.white, size: 36),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: AppTypography.ui(fontSize: 11, fontWeight: FontWeight.w900, color: AppColors.textPrimary),
          ),
        ],
      ),
    );
  }

  Widget _buildChestNode({required double xOffset}) {
    return Transform.translate(
      offset: Offset(xOffset, 0),
      child: GestureDetector(
        onTap: _onChestTap,
        child: Column(
          children: [
            Container(
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                color: _chestOpened ? AppColors.paddleBlack : AppColors.xpGold,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: _chestOpened ? AppColors.darkObsidianCard : AppColors.radiantGold,
                    offset: const Offset(0, 5),
                    blurRadius: 0,
                  ),
                ],
              ),
              child: Center(
                child: Icon(
                  _chestOpened ? Icons.lock_open_rounded : Icons.inventory_2_rounded,
                  color: _chestOpened ? AppColors.slate400 : AppColors.darkObsidianElevated,
                  size: 30,
                ),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              _chestOpened ? 'Claimed' : 'Loot Chest',
              style: AppTypography.ui(
                fontSize: 10,
                fontWeight: FontWeight.w800,
                color: _chestOpened ? AppColors.voltLime : AppColors.xpGold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLockedNode(String title, {required double xOffset}) {
    return Transform.translate(
      offset: Offset(xOffset, 0),
      child: Column(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: const BoxDecoration(
              color: AppColors.darkObsidianCardLight,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.paddleBlack,
                  offset: Offset(0, 5),
                  blurRadius: 0,
                ),
              ],
            ),
            child: const Center(
              child: Icon(Icons.lock_rounded, color: AppColors.slate500, size: 24),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            title,
            style: AppTypography.ui(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.slate500),
          ),
        ],
      ),
    );
  }

  Widget _buildCrownNode({required double xOffset}) {
    return Transform.translate(
      offset: Offset(xOffset, 0),
      child: GestureDetector(
        onTap: () => AppNavigator.toBidding(context),
        child: Column(
          children: [
            Container(
              width: 68,
              height: 68,
              decoration: const BoxDecoration(
                color: AppColors.amethystPurple, // Amethyst purple
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.slate600,
                    offset: Offset(0, 6),
                    blurRadius: 0,
                  ),
                ],
              ),
              child: const Center(
                child: Icon(Icons.military_tech_rounded, color: Colors.white, size: 36),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              '👑 Champion Arena (RM 200+)',
              style: AppTypography.ui(fontSize: 11, fontWeight: FontWeight.w900, color: AppColors.amethystPurple),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // TAB 2: DAILY & FRIEND QUESTS VIEW
  // ==========================================
  Widget _buildQuestsView() {
    return ThemeScope(
      builder: (context, isDark) {
        final cardBg = isDark ? const Color(0xFF151821) : Colors.white;
        final borderCol = isDark ? Colors.white.withValues(alpha: 0.08) : const Color(0xFFE2E8F0);
        final textPrimary = isDark ? Colors.white : const Color(0xFF0F172A);
        final textSecondary = isDark ? const Color(0xFF8A94A6) : const Color(0xFF64748B);
        const emerald = Color(0xFF10B981);

        return LayoutBuilder(
          builder: (context, constraints) {
            final isDesktop = constraints.maxWidth >= 820;

            final friendQuestCard = Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: cardBg,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: borderCol),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: isDark ? 0.05 : 0.08),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          'FRIEND QUEST • 4 DAYS LEFT',
                          style: AppTypography.ui(fontSize: 10, fontWeight: FontWeight.w800, color: textSecondary, letterSpacing: 0.6),
                        ),
                      ),
                      Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                          color: emerald.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(9),
                        ),
                        child: const Icon(Icons.card_giftcard_rounded, size: 17, color: emerald),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text('Play a match with a Sparring Partner', style: AppTypography.ui(fontSize: 15.5, fontWeight: FontWeight.w800, color: textPrimary)),
                  const SizedBox(height: 4),
                  Text('0 / 1 matches completed · Reward: +150 XP & Mystery Chest', style: AppTypography.ui(fontSize: 12, color: textSecondary)),
                  const SizedBox(height: 14),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: LinearProgressIndicator(
                      value: 0.05,
                      minHeight: 6,
                      backgroundColor: isDark ? const Color(0xFF1E2433) : const Color(0xFFE2E8F0),
                      valueColor: const AlwaysStoppedAnimation<Color>(emerald),
                    ),
                  ),
                  if (isDesktop) const Spacer() else const SizedBox(height: 18),
                  if (isDesktop) const SizedBox(height: 18),
                  Align(
                    alignment: isDesktop ? Alignment.centerLeft : Alignment.center,
                    child: SizedBox(
                      width: isDesktop ? null : double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Sparring Partner Radar opened — 14 players nearby!'), backgroundColor: emerald),
                        ),
                        icon: const Icon(Icons.person_add_alt_1_rounded, size: 15),
                        label: const Text('Find Sparring Partner'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isDark ? const Color(0xFF1E2433) : const Color(0xFFF1F5F9),
                          foregroundColor: textPrimary,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10), side: BorderSide(color: borderCol)),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );

            final dailyQuestCard = Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: cardBg,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: emerald.withValues(alpha: 0.35)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: emerald.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          'DAILY QUEST • COMPLETED',
                          style: AppTypography.ui(fontSize: 10, fontWeight: FontWeight.w800, color: emerald, letterSpacing: 0.6),
                        ),
                      ),
                      Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                          color: emerald.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(9),
                        ),
                        child: const Icon(Icons.inventory_2_rounded, size: 17, color: emerald),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text('Earn 10 XP at 3 Damansara', style: AppTypography.ui(fontSize: 15.5, fontWeight: FontWeight.w800, color: textPrimary)),
                  const SizedBox(height: 4),
                  Text('10 / 10 XP earned · Reward: Blue Arena Loot Chest', style: AppTypography.ui(fontSize: 12, color: textSecondary)),
                  const SizedBox(height: 14),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: LinearProgressIndicator(
                      value: 1.0,
                      minHeight: 6,
                      backgroundColor: isDark ? const Color(0xFF1E2433) : const Color(0xFFE2E8F0),
                      valueColor: const AlwaysStoppedAnimation<Color>(emerald),
                    ),
                  ),
                  if (isDesktop) const Spacer() else const SizedBox(height: 18),
                  if (isDesktop) const SizedBox(height: 18),
                  Align(
                    alignment: isDesktop ? Alignment.centerLeft : Alignment.center,
                    child: SizedBox(
                      width: isDesktop ? null : double.infinity,
                      child: ElevatedButton(
                        onPressed: _questClaimed
                            ? null
                            : () {
                                setState(() => _questClaimed = true);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Reward Claimed: +1 Blue Arena Loot Chest!'), backgroundColor: emerald),
                                );
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isDark ? Colors.white : const Color(0xFF0F172A),
                          foregroundColor: isDark ? const Color(0xFF090B10) : Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                        child: Text(
                          _questClaimed ? 'Claimed ✓' : 'Claim Reward →',
                          style: AppTypography.ui(fontSize: 12.5, fontWeight: FontWeight.w900, color: isDark ? const Color(0xFF090B10) : Colors.white),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );

            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: isDesktop ? 28 : 16, vertical: 20),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1120),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                        decoration: BoxDecoration(
                          color: cardBg,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: borderCol),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(color: emerald.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(11)),
                              child: const Icon(Icons.diamond_rounded, size: 20, color: emerald),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('VENUE QUESTS & EXPEDITIONS', style: AppTypography.ui(fontSize: 10.5, fontWeight: FontWeight.w800, color: emerald, letterSpacing: 0.8)),
                                  const SizedBox(height: 2),
                                  Text('Complete Quests to Win Chests & XP', style: AppTypography.ui(fontSize: 16.5, fontWeight: FontWeight.w900, color: textPrimary)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),
                      if (isDesktop)
                        IntrinsicHeight(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(child: friendQuestCard),
                              const SizedBox(width: 18),
                              Expanded(child: dailyQuestCard),
                            ],
                          ),
                        )
                      else ...[
                        friendQuestCard,
                        const SizedBox(height: 16),
                        dailyQuestCard,
                      ],
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildPracticeView() {
    return SingleChildScrollView(
      key: const ValueKey('practice_view'),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Practice Sky Blue Banner (From Duolingo Image 4)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.ittfTableBorder,
              borderRadius: BorderRadius.circular(12),
              boxShadow: const [
                BoxShadow(color: AppColors.voltLime, offset: Offset(0, 5), blurRadius: 0),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'PRACTICE & SKILL DRILLS',
                        style: AppTypography.ui(fontSize: 11, fontWeight: FontWeight.w900, color: Colors.white70),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Sharpen Your Table Tennis Skills',
                        style: AppTypography.ui(fontSize: 16, fontWeight: FontWeight.w900, color: Colors.white),
                      ),
                    ],
                  ),
                ),
                const Text('🏓', style: TextStyle(fontSize: 36)),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Responsive Desktop vs Mobile Skill Drills Layout
          LayoutBuilder(
            builder: (context, constraints) {
              final isDesktop = constraints.maxWidth >= 860;
              final dailyCard = Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: AppColors.paddleBlack,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.slate600, width: 1.5),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: AppColors.ittfTableBorder.withValues(alpha: 0.18),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            'DAILY FEATURED · +20 XP',
                            style: AppTypography.ui(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              color: AppColors.ittfTableBorder,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Daily Warmup Drill',
                          style: AppTypography.ui(fontSize: 18, fontWeight: FontWeight.w900, color: Colors.white),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Rally 50 balls with Robot Trainer at Table T1',
                          style: AppTypography.ui(fontSize: 12.5, color: AppColors.textSecondary),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    TactileButton.blue(
                      text: 'Start Drill · +20 XP',
                      onPressed: () => AppNavigator.toTables(context),
                      height: 44,
                    ),
                  ],
                ),
              );

              final drills = [
                ('Mistake Review & Match Replay', 'Analyze lost points from yesterday', Icons.replay_rounded, AppColors.radiantGold),
                ('Forehand Top-Spin Power Drill', 'Speed target training at Table T3', Icons.flash_on_rounded, AppColors.ittfTableBorder),
                ('Backhand Slice & Return Practice', 'Master defensive underspin returns', Icons.shield_rounded, AppColors.voltLime),
                ('Solo Robot Ball Machine Session', 'Book 30 mins solo drill', Icons.smart_toy_rounded, AppColors.amethystPurple),
              ];

              if (!isDesktop) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    dailyCard,
                    const SizedBox(height: 20),
                    Text(
                      'SKILL DRILLS MATRIX',
                      style: AppTypography.ui(fontSize: 10, fontWeight: FontWeight.w800, color: AppColors.textSecondary, letterSpacing: 0.8),
                    ),
                    const SizedBox(height: 10),
                    ...drills.map((d) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _buildSkillDrillTile(d.$1, d.$2, d.$3, d.$4),
                    )),
                  ],
                );
              }

              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 4, child: dailyCard),
                  const SizedBox(width: 20),
                  Expanded(
                    flex: 6,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'SKILL DRILLS MATRIX',
                          style: AppTypography.ui(fontSize: 10.5, fontWeight: FontWeight.w800, color: AppColors.textSecondary, letterSpacing: 0.8),
                        ),
                        const SizedBox(height: 12),
                        GridView.count(
                          crossAxisCount: 2,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 2.2,
                          children: drills
                              .map((d) => _HoverableSkillDrillCard(
                                    title: d.$1,
                                    subtitle: d.$2,
                                    icon: d.$3,
                                    color: d.$4,
                                    onTap: () => AppNavigator.toTables(context),
                                  ))
                              .toList(),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildSkillDrillTile(String title, String subtitle, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.paddleBlack,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.slate600, width: 1.2),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: color.withValues(alpha: 0.3),
                  offset: const Offset(0, 3),
                  blurRadius: 0,
                ),
              ],
            ),
            child: Icon(icon, color: Colors.white, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTypography.ui(fontSize: 13, fontWeight: FontWeight.w800, color: Colors.white),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: AppTypography.ui(fontSize: 10, color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
          Icon(Icons.arrow_forward_ios_rounded, color: AppColors.textSecondary, size: 14),
        ],
      ),
    );
  }
}


class _HoverableSkillDrillCard extends StatefulWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _HoverableSkillDrillCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  State<_HoverableSkillDrillCard> createState() =>
      _HoverableSkillDrillCardState();
}

class _HoverableSkillDrillCardState extends State<_HoverableSkillDrillCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          curve: Curves.easeOutCubic,
          transform: Matrix4.translationValues(0, _hovered ? -2 : 0, 0),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: _hovered ? const Color(0xFF1A1F2E) : AppColors.paddleBlack,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: _hovered
                  ? widget.color.withValues(alpha: 0.7)
                  : AppColors.slate600.withValues(alpha: 0.6),
              width: 1.5,
            ),
            boxShadow: _hovered
                ? [
                    BoxShadow(
                      color: widget.color.withValues(alpha: 0.16),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ]
                : [],
          ),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: widget.color.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(widget.icon, color: widget.color, size: 22),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      widget.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.ui(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      widget.subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.ui(
                        fontSize: 11.5,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 14,
                color: _hovered ? widget.color : AppColors.textSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
