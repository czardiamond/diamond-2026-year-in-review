import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

// Premium Lagos editorial Wrapped — v3.
// Cream / forest / burnt orange / gold / ink, one magenta slide.
// Story player: auto-advance 5s, segmented progress, tap sides,
// press-and-hold pause. Every slide fills the screen top-to-bottom.
const _cream = Color(0xFFFFF6E9);
const _forest = Color(0xFF0E3B2E);
const _orange = Color(0xFFFF6B35);
const _gold = Color(0xFFF2B705);
const _ink = Color(0xFF141414);
const _magenta = Color(0xFFD90368);
const _serif = 'EditorialSerif';

class WrappedStoryPage extends StatefulWidget {
  const WrappedStoryPage({super.key});
  @override
  State<WrappedStoryPage> createState() => _State();
}

const _dur = Duration(seconds: 5);

class _Badge {
  const _Badge(this.asset, this.name);
  final String asset;
  final String name;
}

class _Group {
  const _Group(this.issuer, this.total, this.badges, this.bg, this.fg);
  final String issuer;
  final String total;
  final List<_Badge> badges;
  final Color bg;
  final Color fg;
}

_Badge _b(String f, String n) => _Badge('assets/badges/$f', n);

final _groups = <_Group>[
  _Group('OpenAI Academy', '9 badges earned', [
    _b('01-AI-Foundations.png', 'AI Foundations'),
    _b('02-Applied-AI-Foundations.png', 'Applied AI Foundations'),
    _b('03-Scope-AI-Solutions.png', 'Scope AI Solutions'),
    _b('04-Evaluate-AI-Applications.png', 'Evaluate AI Applications'),
    _b('05-AI-for-Educators.png', 'AI for Educators'),
    _b('06-Build-with-Retrieval-Augmented-Generation.png',
        'Build with Retrieval-Augmented Generation'),
    _b('07-Optimize-AI-Application-Performance.png',
        'Optimize AI Application Performance'),
    _b('08-Design-and-Build-Agentic-Systems.png',
        'Design and Build Agentic Systems'),
  ], _forest, _cream),
  _Group('Claude Academy', '18 badges earned', [
    _b('claude-claude-101.png', 'Claude 101'),
    _b('claude-ai-capabilities-and-limitations.png',
        'AI Capabilities and Limitations'),
    _b('claude-ai-fluency-for-builders.png', 'AI Fluency for Builders'),
    _b('claude-introduction-to-claude-cowork.png',
        'Introduction to Claude Cowork'),
    _b('claude-introduction-to-claude-tag.png', 'Introduction to Claude Tag'),
    _b('claude-deploying-claude-enterprise-with-confidence.png',
        'Deploying Claude Enterprise with Confidence'),
    _b('claude-claude-code-101.png', 'Claude Code 101'),
    _b('claude-claude-platform-101.png', 'Claude Platform 101'),
    _b('claude-claude-code-in-action.png', 'Claude Code in Action'),
    _b('claude-ai-fluency-for-nonprofits.png', 'AI Fluency for Nonprofits'),
    _b('claude-ai-fluency-for-educators.png', 'AI Fluency for Educators'),
    _b('claude-ai-fluency-for-creative-work.png',
        'AI Fluency for Creative Work'),
    _b('claude-tool-use-with-the-messages-api.png',
        'Tool Use with the Messages API'),
    _b('claude-introduction-to-evals.png', 'Introduction to Evals'),
    _b('claude-ai-fluency-for-small-businesses.png',
        'AI Fluency for Small Businesses'),
    _b('claude-introduction-to-model-context-protocol.png',
        'Introduction to Model Context Protocol'),
    _b('claude-model-context-protocol-advanced-topics.png',
        'Model Context Protocol: Advanced Topics'),
    _b('claude-ai-fluency-for-pk-12-educators.png',
        'AI Fluency for pK-12 Educators'),
  ], _cream, _ink),
  _Group('Google', '18 badges & certifications', [
    _b('google-skillshop-google-ads-search.png',
        'Google Ads Search Certification'),
    _b('google-skillshop-google-analytics.png',
        'Google Analytics Certification'),
    _b('google-skillshop-ai-powered-performance-ads.png',
        'AI-Powered Performance Ads'),
    _b('google-skillshop-google-ads-video.png', 'Google Ads Video'),
    _b('google-skillshop-display-video-360.png', 'Display & Video 360'),
    _b('google-skillshop-drive-advertising-revenue-ad-manager.png',
        'Drive Advertising Revenue — Ad Manager'),
    _b('google-skillshop-create-engaging-interactive-creatives-web-designer.png',
        'Interactive Creatives — Web Designer'),
    _b('google-skillshop-make-impactful-creatives-web-designer.png',
        'Make Impactful Creatives — Web Designer'),
    _b('google-skills-create-ml-models-bigquery-ml.png',
        'Create ML Models with BigQuery ML'),
    _b('google-skills-introduction-to-looker.png', 'Introduction to Looker'),
    _b('google-skills-digital-transformation-google-cloud.png',
        'Digital Transformation with Google Cloud'),
    _b('google-skills-innovating-google-cloud-ai.png',
        'Innovating with Google Cloud AI'),
    _b('google-skills-exploring-data-transformation-google-cloud.png',
        'Exploring Data Transformation'),
    _b('google-skills-trust-security-google-cloud.png',
        'Trust and Security with Google Cloud'),
    _b('google-skills-scaling-google-cloud-operations.png',
        'Scaling with Google Cloud Operations'),
    _b('google-skills-modernize-infrastructure-applications-google-cloud.png',
        'Modernize Infrastructure & Apps'),
    _b('google-skills-introduction-data-analytics-google-cloud.png',
        'Introduction to Data Analytics'),
    _b('google-skills-build-certification-study-guide-pmle.png',
        'Certification Study Guide: PMLE'),
  ], _gold, _ink),
  _Group('HubSpot · IBM · PMI', '5 more credentials', [
    _b('hubspot-social-media.png', 'HubSpot Social Media Marketing'),
    _b('hubspot-revenue-operations.png', 'HubSpot Revenue Operations'),
    _b('ibm-python-data-science.png', 'IBM Python for Data Science'),
    _b('ibm-storage-cloud-essentials.png', 'IBM Storage & Cloud Essentials'),
    _b('pmi-generative-ai.png', 'PMI Generative AI Overview'),
  ], _orange, _ink),
];

// Badge slides: max 4 large collectible cards each.
List<({ _Group g, List<_Badge> items, int part, int parts})> get _badgeSlides {
  final out = <({ _Group g, List<_Badge> items, int part, int parts})>[];
  for (final g in _groups) {
    final parts = (g.badges.length / 4).ceil();
    for (var i = 0; i < parts; i++) {
      out.add((
        g: g,
        items: g.badges.skip(i * 4).take(4).toList(),
        part: i + 1,
        parts: parts,
      ));
    }
  }
  return out;
}

// cover, builder, chapters, big70, badges..., builds, modes,
// pawfolio, cooksmart, wordplay, summary, closing
int get _count => 4 + _badgeSlides.length + 7;

class _State extends State<WrappedStoryPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _progress;
  int _index = 0;
  bool _paused = false;
  bool _holding = false;
  DateTime? _downAt;
  Offset? _downPos;
  DateTime _suppressUntil = DateTime.fromMillisecondsSinceEpoch(0);
  Timer? _holdTimer;

  @override
  void initState() {
    super.initState();
    final s = int.tryParse(Uri.base.queryParameters['slide'] ?? '') ?? 0;
    _index = s.clamp(0, _count - 1);
    _progress = AnimationController(vsync: this, duration: _dur)
      ..addStatusListener((st) {
        if (st == AnimationStatus.completed && _index < _count - 1) {
          _go(_index + 1);
        }
      });
    if (Uri.base.queryParameters.containsKey('slide')) {
      _paused = true;
      _progress.value = 0.35;
    } else {
      _progress.forward();
    }
  }

  @override
  void dispose() {
    _holdTimer?.cancel();
    _progress.dispose();
    super.dispose();
  }

  void _go(int i) => setState(() {
        _index = i.clamp(0, _count - 1);
        _progress.reset();
        if (_index == _count - 1) {
          _progress.value = 1;
        } else if (!_paused) {
          _progress.forward();
        }
      });

  void _pause() {
    _progress.stop();
    if (mounted) setState(() => _paused = true);
  }

  void _resume() {
    if (_index >= _count - 1) return;
    setState(() => _paused = false);
    _progress.forward();
  }

  void _onDown(PointerDownEvent e) {
    _downAt = DateTime.now();
    _downPos = e.position;
    _holdTimer?.cancel();
    _holdTimer = Timer(const Duration(milliseconds: 280), () {
      _holding = true;
      _pause();
    });
  }

  void _onUp(PointerUpEvent e) {
    _holdTimer?.cancel();
    final held = _holding;
    _holding = false;
    if (held) {
      _resume();
      return;
    }
    if (DateTime.now().isBefore(_suppressUntil)) return;
    final down = _downAt;
    if (down == null ||
        DateTime.now().difference(down) >
            const Duration(milliseconds: 280)) {
      return;
    }
    final w = MediaQuery.sizeOf(context).width;
    final x = _downPos?.dx ?? e.position.dx;
    Timer(const Duration(milliseconds: 90), () {
      if (!mounted || DateTime.now().isBefore(_suppressUntil)) return;
      if (x < w * 0.32) {
        if (_index > 0) _go(_index - 1);
      } else if (_index < _count - 1) {
        _go(_index + 1);
      }
    });
  }

  void _suppress() =>
      _suppressUntil = DateTime.now().add(const Duration(milliseconds: 600));

  Future<void> _openBadge(_Badge b) async {
    _suppress();
    _pause();
    await showDialog<void>(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: _cream,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Image.asset(b.asset, height: 280, fit: BoxFit.contain),
            const SizedBox(height: 16),
            Text(b.name,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontFamily: _serif,
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    color: _ink)),
            const SizedBox(height: 16),
            FilledButton(
                onPressed: () => Navigator.pop(ctx),
                style: FilledButton.styleFrom(backgroundColor: _forest),
                child: const Text('Close')),
          ]),
        ),
      ),
    );
    _resume();
  }

  @override
  Widget build(BuildContext context) {
    final slides = _slides();
    return Scaffold(
      body: Listener(
        onPointerDown: _onDown,
        onPointerUp: _onUp,
        child: Stack(children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 450),
            child: KeyedSubtree(
                key: ValueKey(_index), child: slides[_index]),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 10, 14, 0),
                child: AnimatedBuilder(
                  animation: _progress,
                  builder: (_, _) => Row(
                    children: [
                      for (var i = 0; i < _count; i++) ...[
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(99),
                            child: LinearProgressIndicator(
                              value: i < _index
                                  ? 1
                                  : i == _index
                                      ? _progress.value
                                      : 0,
                              minHeight: 4,
                              backgroundColor:
                                  Colors.black.withValues(alpha: 0.22),
                              valueColor:
                                  const AlwaysStoppedAnimation(_orange),
                            ),
                          ),
                        ),
                        if (i < _count - 1) const SizedBox(width: 3),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
          if (_holding)
            const Positioned(
              top: 44,
              right: 16,
              child: Chip(
                label: Text('Paused'),
                backgroundColor: _ink,
                labelStyle: TextStyle(color: _cream),
              ),
            ),
        ]),
      ),
    );
  }

  List<Widget> _slides() => [
        _cover(),
        _builder(),
        _chapters(),
        _big70(),
        for (final s in _badgeSlides) _badgeSlide(s),
        _topBuilds(),
        _modes(),
        _appSlide(
          bg: _forest, fg: _cream, kicker: 'NOVEMBER · AI PET CARE',
          title: 'PawFolio', asset: 'assets/apps/pawfolio.jpg',
          line: 'A whole world for pets — academy, marketplace, care.',
          stats: const [('60', 'units'), ('300', 'lessons'), ('900', 'questions')],
          angle: -0.035,
        ),
        _appSlide(
          bg: _orange, fg: _ink, kicker: 'DECEMBER · SHIP. LISTEN. REBUILD.',
          title: 'CookSmart', asset: 'assets/apps/cooksmart.jpg',
          line: 'Published, then rebuilt around 15 rules for intuitive, delightful design.',
          stats: const [('15', 'design rules'), ('1', 'kitchen'), ('∞', 'recipes')],
          angle: 0.035,
        ),
        _appSlide(
          bg: _cream, fg: _ink, kicker: 'BUILD HIGHLIGHT · PLAY',
          title: 'Word-play', asset: 'assets/apps/word-play.png',
          line: 'Small game, sharp words. Built to be replayed.',
          stats: const [('A–Z', 'letters'), ('Daily', 'play'), ('Fun', 'first')],
          angle: -0.03, portrait: true,
        ),
        _summary(),
        _closing(),
      ];

  // ---------- shared pieces ----------
  Widget _shell(Color bg, Widget child, {Widget? deco}) => Container(
        width: double.infinity,
        height: double.infinity,
        color: bg,
        child: Stack(children: [
          if (deco != null) Positioned.fill(child: deco),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 34, 24, 22),
              child: child,
            ),
          ),
        ]),
      );

  Widget _kicker(String t, Color c) => Text(t,
      style: TextStyle(
          color: c, fontSize: 13, fontWeight: FontWeight.w900,
          letterSpacing: 2.4));

  Widget _footer(String t, Color c) => Row(children: [
        Flexible(
          child: Text('DIAMOND ANYANWU',
              maxLines: 1, overflow: TextOverflow.ellipsis,
              style: TextStyle(
                  color: c, fontSize: 11, fontWeight: FontWeight.w900,
                  letterSpacing: 1.4)),
        ),
        const SizedBox(width: 12),
        Flexible(
          child: Text(t,
              maxLines: 1, overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.right,
              style: TextStyle(
                  color: c, fontSize: 11, fontWeight: FontWeight.w700,
                  letterSpacing: 1.0)),
        ),
      ]);

  TextStyle _display(double s, Color c, {double h = 0.98}) => TextStyle(
      fontFamily: _serif, fontSize: s, height: h,
      fontWeight: FontWeight.w900, color: c);

  Widget _arcs(Color c, {bool topRight = true}) => CustomPaint(
      painter: _ArcPainter(c, topRight: topRight));

  // ---------- slides ----------
  Widget _cover() => _shell(_cream, deco: _arcs(_gold),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _kicker('2026 YEAR IN REVIEW · LAGOS', _orange),
          const SizedBox(height: 18),
          const Align(alignment: Alignment.centerRight, child: _Flower(size: 150)),
          const Spacer(),
          Text('MY', style: _display(64, _forest)),
          Text('2026', style: _display(118, _orange, h: 0.9)),
          const SizedBox(height: 18),
          Container(height: 6, width: 120, color: _gold),
          const SizedBox(height: 18),
          const Text('Diamond Anyanwu\nLagos',
              style: TextStyle(
                  fontFamily: _serif, fontSize: 34, height: 1.05,
                  fontWeight: FontWeight.w900, color: _ink)),
          const SizedBox(height: 12),
          const Text('Operations. Content. Product. AI.',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.w700)),
          const Spacer(),
          const Wrap(spacing: 8, runSpacing: 8, children: [
            _Pill('70 badges', _forest, _cream),
            _Pill('97 pins', _gold, _ink),
            _Pill('5 builds', _orange, _cream),
          ]),
          const SizedBox(height: 22),
          _footer('TAP TO PLAY →', _ink),
        ]));

  Widget _builder() => _shell(_gold, deco: _arcs(_orange, topRight: false),
        Column(children: [
          _kicker('MY 2026 PERSONALITY', _ink),
          const SizedBox(height: 14),
          Expanded(
            child: Stack(alignment: Alignment.center, children: [
              Transform.rotate(
                  angle: -0.07,
                  child: _stackCard(_orange, const SizedBox.expand())),
              Transform.rotate(
                  angle: 0.06,
                  child: _stackCard(_magenta, const SizedBox.expand())),
              _stackCard(
                _forest,
                Column(children: [
                  const SizedBox(height: 18),
                  const _Flower(size: 185),
                  const Spacer(),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 30),
                    child: Text(
                      '“Operations taught me systems.\nBuilding taught me taste.”',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontFamily: _serif, fontStyle: FontStyle.italic,
                          color: _gold, fontSize: 20, height: 1.3),
                    ),
                  ),
                  const Spacer(),
                  Text('The Builder',
                      textAlign: TextAlign.center,
                      style: _display(44, _cream)),
                  const SizedBox(height: 12),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 26),
                    child: Text(
                      'Five years running operations. Then content, product and AI — always shipping the next thing.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: _cream, fontSize: 17, height: 1.35),
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 8, runSpacing: 8,
                      children: [
                        _Pill('Operations', _gold, _ink),
                        _Pill('Content', _cream, _ink),
                        _Pill('Product', _orange, _cream),
                        _Pill('AI', _cream, _ink),
                      ]),
                  const SizedBox(height: 30),
                ]),
              ),
            ]),
          ),
          const SizedBox(height: 18),
          _footer('PERSONALITY · 01', _ink),
        ]));

  Widget _stackCard(Color c, Widget child) => Container(
        width: double.infinity,
        height: double.infinity,
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        decoration: BoxDecoration(
            color: c,
            borderRadius: BorderRadius.circular(36),
            boxShadow: const [
              BoxShadow(color: Colors.black26, blurRadius: 24, offset: Offset(0, 12))
            ]),
        child: child,
      );

  Widget _chapters() {
    const rows = [
      ('MAY–SEP', 'DataLens Africa', 'AI data annotation & quality review', _forest, _cream),
      ('OCT', 'Rubelle Water', 'Closing a five-year GM chapter, 2021–2026', _orange, _cream),
      ('NOV', '70 credentials', 'Google · OpenAI · Claude · HubSpot · IBM · PMI', _gold, _ink),
      ('NOV–DEC', 'PawFolio · CookSmart', 'Built, published, rebuilt with intent', _forest, _cream),
      ('DEC', 'Dribbble approved', 'Designer account public, 4 shots live', _orange, _cream),
      ('ALL YEAR', 'My Piece', '97 pins — weather-ready style, piece by piece', _gold, _ink),
    ];
    return _shell(_cream, deco: _arcs(_gold),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _kicker('THE YEAR, CHAPTER BY CHAPTER', _orange),
          const SizedBox(height: 12),
          Text('Your year,\nin chapters', style: _display(40, _forest)),
          const SizedBox(height: 20),
          Expanded(
            child: Column(children: [
              for (final r in rows)
                Expanded(
                  child: Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 18, vertical: 6),
                    decoration: BoxDecoration(
                        color: r.$4,
                        borderRadius: BorderRadius.circular(24)),
                    child: Row(children: [
                      SizedBox(
                          width: 74,
                          child: Text(r.$1,
                              style: TextStyle(
                                  color: r.$5, fontWeight: FontWeight.w900,
                                  fontSize: 13, letterSpacing: 1))),
                      Expanded(
                        child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(r.$2, maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                      fontFamily: _serif, color: r.$5,
                                      fontSize: 19,
                                      fontWeight: FontWeight.w900)),
                              Text(r.$3, maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                      color: r.$5, fontSize: 12.5)),
                            ]),
                      ),
                    ]),
                  ),
                ),
            ]),
          ),
          _footer('CHAPTERS · 02', _ink),
        ]));
  }

  Widget _big70() => _shell(_ink, deco: const _Ribbons(),
        Column(children: [
          _kicker('NOVEMBER · CREDENTIALS EARNED', _gold),
          const Spacer(),
          const Text('70',
              style: TextStyle(
                  fontFamily: _serif, fontSize: 230, height: 0.9,
                  fontWeight: FontWeight.w900, color: _cream)),
          Text('badges &\ncertifications',
              textAlign: TextAlign.center, style: _display(42, _gold)),
          const SizedBox(height: 20),
          const Wrap(
              alignment: WrapAlignment.center, spacing: 8, runSpacing: 8,
              children: [
                _Pill('9 OpenAI', _cream, _ink),
                _Pill('18 Claude', _orange, _cream),
                _Pill('18 Google', _gold, _ink),
                _Pill('HubSpot · IBM · PMI', _cream, _ink),
              ]),
          const Spacer(),
          _footer('THE RECEIPTS →', _cream),
        ]));

  Widget _badgeSlide(
      ({ _Group g, List<_Badge> items, int part, int parts}) s) {
    final g = s.g;
    final first = g.issuer == 'OpenAI Academy' && s.part == 1;
    return _shell(g.bg, deco: _arcs(g.fg.withValues(alpha: 0.25)),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _kicker(
              '${g.issuer.toUpperCase()} · ${s.part}/${s.parts} · 49 SHOWN OF 70',
              g.fg),
          const SizedBox(height: 10),
          Text(first ? 'Your badges,\nup close' : g.issuer,
              style: _display(40, g.fg)),
          const SizedBox(height: 6),
          Text(g.total,
              style: TextStyle(
                  color: g.fg, fontSize: 17, fontWeight: FontWeight.w800)),
          const SizedBox(height: 18),
          Expanded(
            child: g.issuer == 'OpenAI Academy'
                ? Column(children: [
                    for (var r = 0; r < 2; r++) ...[
                      Expanded(
                        child: Row(children: [
                          for (var c = 0; c < 2; c++) ...[
                            Expanded(
                              child: (r * 2 + c) < s.items.length
                                  ? _badgeCard(s.items[r * 2 + c])
                                  : _badgeFiller(g),
                            ),
                            if (c == 0) const SizedBox(width: 14),
                          ],
                        ]),
                      ),
                      if (r == 0) const SizedBox(height: 14),
                    ],
                  ])
                : Column(children: [
                    for (var i = 0; i < 4; i++) ...[
                      Expanded(
                        child: i < s.items.length
                            ? _badgeRow(s.items[i])
                            : _badgeFiller(g),
                      ),
                      if (i < 3) const SizedBox(height: 14),
                    ],
                  ]),
          ),
          const SizedBox(height: 14),
          _footer('TAP A BADGE TO ENLARGE', g.fg),
        ]));
  }

  Widget _badgeCard(_Badge b) => GestureDetector(
        key: ValueKey('badge-${b.name}'),
        onTap: () => _openBadge(b),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
              color: _cream,
              borderRadius: BorderRadius.circular(28),
              boxShadow: const [
                BoxShadow(
                    color: Colors.black26, blurRadius: 18,
                    offset: Offset(0, 10))
              ]),
          child: Column(children: [
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                    color: const Color(0xFFE9DFC9),
                    borderRadius: BorderRadius.circular(20)),
                child: Image.asset(b.asset, fit: BoxFit.contain),
              ),
            ),
            const SizedBox(height: 10),
            Text(b.name,
                textAlign: TextAlign.center,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                    fontSize: 15, height: 1.15,
                    fontWeight: FontWeight.w900, color: _ink)),
          ]),
        ),
      );

  Widget _badgeRow(_Badge b) => GestureDetector(
        key: ValueKey('badge-${b.name}'),
        onTap: () => _openBadge(b),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
              color: _cream,
              borderRadius: BorderRadius.circular(28),
              boxShadow: const [
                BoxShadow(
                    color: Colors.black26, blurRadius: 18,
                    offset: Offset(0, 10))
              ]),
          child: Row(children: [
            Expanded(
              flex: 6,
              child: Container(
                height: double.infinity,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                    color: const Color(0xFFE9DFC9),
                    borderRadius: BorderRadius.circular(20)),
                child: Image.asset(b.asset, fit: BoxFit.contain),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              flex: 5,
              child: Text(b.name,
                  style: const TextStyle(
                      fontFamily: _serif, fontSize: 19, height: 1.15,
                      fontWeight: FontWeight.w900, color: _ink)),
            ),
          ]),
        ),
      );

  Widget _badgeFiller(_Group g) => Container(
        width: double.infinity,
        height: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
            color: _ink, borderRadius: BorderRadius.circular(28)),
        child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(g.total,
                  style: const TextStyle(
                      fontFamily: _serif, color: _gold, fontSize: 26,
                      fontWeight: FontWeight.w900, height: 1.1)),
              const SizedBox(height: 8),
              Text('${g.issuer} — part of 70 credentials earned in 2026.',
                  style: const TextStyle(color: _cream, fontSize: 15)),
            ]),
      );

  Widget _topBuilds() {
    const builds = [
      ('1', 'PawFolio', 'AI pet care · 900 questions', 'assets/apps/pawfolio.jpg'),
      ('2', 'CookSmart', 'AI kitchen companion', 'assets/apps/cooksmart.jpg'),
      ('3', 'Word-play', 'Daily word game', 'assets/apps/word-play.png'),
      ('4', 'Living Study Guide', 'Source-linked learning', 'assets/apps/living-study-guide.jpg'),
      ('5', 'Inbox Assistant', 'Gmail reply drafts', 'assets/apps/inbox-assistant.jpg'),
    ];
    return _shell(_ink, deco: _arcs(_gold),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _kicker('RANKED · REAL SCREENSHOTS', _gold),
          const SizedBox(height: 10),
          Text('My Top Builds', style: _display(44, _cream)),
          const SizedBox(height: 18),
          Expanded(
            child: Column(children: [
              for (final b in builds)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(children: [
                      Text(b.$1,
                          style: const TextStyle(
                              fontFamily: _serif, fontSize: 40,
                              fontWeight: FontWeight.w900, color: _gold)),
                      const SizedBox(width: 14),
                      _PhoneFrame(asset: b.$4, width: 86, angle: -0.03),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 4),
                                color: _cream,
                                child: Text(b.$2,
                                    style: const TextStyle(
                                        fontSize: 19,
                                        fontWeight: FontWeight.w900,
                                        color: _ink)),
                              ),
                              const SizedBox(height: 7),
                              Text(b.$3,
                                  style: const TextStyle(
                                      color: _cream, fontSize: 15)),
                            ]),
                      ),
                    ]),
                  ),
                ),
            ]),
          ),
          _footer('TOP BUILDS · 2026', _cream),
        ]));
  }

  Widget _modes() {
    const modes = [
      ('#1', 'Product Design', 1.0, _cream),
      ('#2', 'Social Media & Content', 0.88, _gold),
      ('#3', 'AI Tools & Automation', 0.76, _orange),
      ('#4', 'Operations', 0.64, _forest),
      ('#5', 'Geospatial', 0.52, _ink),
    ];
    return _shell(_magenta, deco: _arcs(_cream.withValues(alpha: 0.3)),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _kicker('ONE MAGENTA MOMENT', _cream),
          const SizedBox(height: 14),
          Text('Your top\nmodes were', style: _display(52, _cream)),
          const SizedBox(height: 28),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                for (final m in modes)
                  Row(children: [
                    Expanded(
                      flex: (m.$3 * 100).round(),
                      child: Container(
                        height: 64,
                        decoration: BoxDecoration(
                            color: m.$4,
                            borderRadius: const BorderRadius.horizontal(
                                right: Radius.circular(99))),
                      ),
                    ),
                    const SizedBox(width: 14),
                    SizedBox(
                      width: 128,
                      child: Text('${m.$1}\n${m.$2}',
                          style: const TextStyle(
                              color: _cream, fontSize: 16, height: 1.2,
                              fontWeight: FontWeight.w900)),
                    ),
                  ]),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _footer('TOP MODES · 2026', _cream),
        ]));
  }

  Widget _appSlide({
    required Color bg, required Color fg, required String kicker,
    required String title, required String asset, required String line,
    required List<(String, String)> stats, required double angle,
    bool portrait = false,
  }) =>
      _shell(bg, deco: _arcs(fg.withValues(alpha: 0.28), topRight: false),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            _kicker(kicker, fg),
            const SizedBox(height: 10),
            FittedBox(fit: BoxFit.scaleDown, alignment: Alignment.centerLeft, child: Text(title, maxLines: 1, style: _display(58, fg))),
            const SizedBox(height: 16),
            Expanded(
              child: Center(
                child: Stack(alignment: Alignment.center, children: [
                  Transform.rotate(
                    angle: angle * 2.2,
                    child: Container(
                      width: 252, height: 470,
                      decoration: BoxDecoration(
                          color: _gold,
                          borderRadius: BorderRadius.circular(44)),
                    ),
                  ),
                  _PhoneFrame(
                      asset: asset, width: 252, angle: angle,
                      portrait: portrait, big: true),
                ]),
              ),
            ),
            const SizedBox(height: 18),
            Text(line,
                style: TextStyle(
                    color: fg, fontSize: 18, height: 1.3,
                    fontWeight: FontWeight.w700)),
            const SizedBox(height: 16),
            Row(children: [
              for (final s in stats) ...[
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                        color: fg.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                            color: fg.withValues(alpha: 0.35))),
                    child: Column(children: [
                      Text(s.$1,
                          style: TextStyle(
                              fontFamily: _serif, color: fg, fontSize: 26,
                              fontWeight: FontWeight.w900)),
                      Text(s.$2,
                          style: TextStyle(color: fg, fontSize: 12.5)),
                    ]),
                  ),
                ),
                if (s != stats.last) const SizedBox(width: 10),
              ],
            ]),
            const SizedBox(height: 18),
            _footer(title.toUpperCase(), fg),
          ]));

  Widget _summary() => _shell(_forest, deco: _arcs(_gold),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _kicker('THE SHARE CARD', _gold),
          const SizedBox(height: 12),
          Text('2026,\nsummed up', style: _display(50, _cream)),
          const SizedBox(height: 22),
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                  color: _cream, borderRadius: BorderRadius.circular(32)),
              child: Column(children: [
                const Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                          child: _ListCol('Top Moments', [
                        '70 credentials',
                        'PawFolio built',
                        'CookSmart shipped',
                        'Dribbble approved',
                        'My Piece, 97 pins',
                      ])),
                      SizedBox(width: 18),
                      Expanded(
                          child: _ListCol('Top Builds', [
                        'PawFolio',
                        'CookSmart',
                        'Word-play',
                        'Living Study Guide',
                        'Inbox Assistant',
                      ])),
                    ]),
                const Spacer(),
                const Divider(color: _ink, thickness: 1.4),
                const SizedBox(height: 16),
                const Row(children: [
                  Expanded(child: _BigStat('97', 'Pinterest pins')),
                  Expanded(child: _BigStat('70', 'Badges earned')),
                ]),
                const SizedBox(height: 18),
                const Row(children: [
                  Expanded(child: _BigStat('Builder', 'Top mode')),
                  Expanded(child: _BigStat('Lagos', 'Home base')),
                ]),
              ]),
            ),
          ),
          const SizedBox(height: 18),
          _footer('SUMMARY · 2026', _cream),
        ]));

  Widget _closing() => _shell(_cream, deco: _arcs(_orange, topRight: false),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _kicker('THANK YOU FOR WATCHING', _orange),
          const SizedBox(height: 16),
          const Align(alignment: Alignment.centerRight, child: _Flower(size: 150)),
          const Spacer(),
          Text('Still\nbuilding.', style: _display(76, _forest)),
          const SizedBox(height: 18),
          const Text(
            '2027 — build in public, ship premium, keep going.',
            style: TextStyle(fontSize: 21, height: 1.35,
                fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 28),
          FilledButton.icon(
            onPressed: () {
              _suppress();
              launchUrl(Uri.parse(
                  'https://diamond-operations-portfolio.vercel.app'));
            },
            icon: const Icon(Icons.arrow_outward),
            label: const Text('View portfolio'),
            style: FilledButton.styleFrom(
                backgroundColor: _forest, foregroundColor: _cream,
                minimumSize: const Size.fromHeight(58),
                textStyle: const TextStyle(
                    fontSize: 17, fontWeight: FontWeight.w900)),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () {
              _suppress();
              launchUrl(Uri.parse('https://dribbble.com/anyanwudiamond'));
            },
            icon: const Icon(Icons.sports_basketball),
            label: const Text('Dribbble — anyanwudiamond'),
            style: OutlinedButton.styleFrom(
                foregroundColor: _ink,
                side: const BorderSide(color: _ink, width: 1.6),
                minimumSize: const Size.fromHeight(58),
                textStyle: const TextStyle(
                    fontSize: 17, fontWeight: FontWeight.w900)),
          ),
          const Spacer(),
          _footer('DIAMOND ANYANWU · 2026 → 2027', _ink),
        ]));
}

class _Pill extends StatelessWidget {
  const _Pill(this.t, this.bg, this.fg);
  final String t;
  final Color bg;
  final Color fg;
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration:
            BoxDecoration(color: bg, borderRadius: BorderRadius.circular(99)),
        child: Text(t,
            style: TextStyle(
                color: fg, fontWeight: FontWeight.w900, fontSize: 13.5)),
      );
}

class _ListCol extends StatelessWidget {
  const _ListCol(this.title, this.items);
  final String title;
  final List<String> items;
  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  color: _orange, fontWeight: FontWeight.w900, fontSize: 14,
                  letterSpacing: 1.2)),
          const SizedBox(height: 12),
          for (var i = 0; i < items.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 11),
              child: Text('${i + 1}  ${items[i]}',
                  style: const TextStyle(
                      fontSize: 16.5, fontWeight: FontWeight.w800,
                      color: _ink, height: 1.15)),
            ),
        ],
      );
}

class _BigStat extends StatelessWidget {
  const _BigStat(this.v, this.l);
  final String v;
  final String l;
  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(v,
              style: const TextStyle(
                  fontFamily: _serif, fontSize: 31,
                  fontWeight: FontWeight.w900, color: _forest)),
          Text(l, style: const TextStyle(fontSize: 14, color: _ink)),
        ],
      );
}

/// Designed phone frame: ink bezel, notch, gradient sheen over the
/// real screenshot so it reads as editorial composition, not a dump.
class _PhoneFrame extends StatelessWidget {
  const _PhoneFrame({
    required this.asset, required this.width, this.angle = 0,
    this.portrait = false, this.big = false,
  });
  final String asset;
  final double width;
  final double angle;
  final bool portrait;
  final bool big;
  @override
  Widget build(BuildContext context) {
    final h = width * (big ? 1.92 : 1.55);
    return Transform.rotate(
      angle: angle,
      child: Container(
        width: width,
        height: h,
        padding: EdgeInsets.all(big ? 10 : 6),
        decoration: BoxDecoration(
            color: _ink,
            borderRadius: BorderRadius.circular(big ? 44 : 26),
            boxShadow: const [
              BoxShadow(
                  color: Colors.black38, blurRadius: 30,
                  offset: Offset(0, 16))
            ]),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(big ? 36 : 21),
          child: Stack(fit: StackFit.expand, children: [
            Image.asset(asset,
                fit: BoxFit.cover,
                alignment: portrait ? Alignment.topCenter : Alignment.center),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0x14FFFFFF),
                    Color(0x00000000),
                    Color(0x330E3B2E),
                  ],
                  stops: [0, 0.45, 1],
                ),
              ),
            ),
            Align(
              alignment: Alignment.topCenter,
              child: Container(
                margin: const EdgeInsets.only(top: 7),
                width: width * 0.34,
                height: big ? 20 : 12,
                decoration: BoxDecoration(
                    color: _ink, borderRadius: BorderRadius.circular(99)),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

class _Flower extends StatelessWidget {
  const _Flower({this.size = 215});
  final double size;
  @override
  Widget build(BuildContext context) => SizedBox(
        width: size,
        height: size,
        child: CustomPaint(painter: _FlowerPainter()),
      );
}

class _FlowerPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    for (var ring = 0; ring < 2; ring++) {
      final n = ring == 0 ? 8 : 8;
      final len = ring == 0 ? 88.0 : 48.0;
      final wid = ring == 0 ? 42.0 : 26.0;
      for (var i = 0; i < n; i++) {
        final a = i * math.pi * 2 / n + ring * 0.39;
        canvas.save();
        canvas.translate(c.dx, c.dy);
        canvas.rotate(a);
        final rect = Rect.fromLTWH(-wid / 2, -len, wid, len);
        final paint = Paint()
          ..shader = const LinearGradient(
                  colors: [_gold, _orange],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter)
              .createShader(rect);
        canvas.drawOval(rect, paint);
        canvas.restore();
      }
    }
    canvas.drawCircle(c, 14, Paint()..color = _gold);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

class _ArcPainter extends CustomPainter {
  _ArcPainter(this.color, {this.topRight = true});
  final Color color;
  final bool topRight;
  @override
  void paint(Canvas canvas, Size size) {
    final center = topRight
        ? Offset(size.width * 1.02, -size.height * 0.04)
        : Offset(-size.width * 0.05, size.height * 1.02);
    for (var i = 0; i < 5; i++) {
      final r = 90.0 + i * 62;
      canvas.drawCircle(
        center,
        r,
        Paint()
          ..color = color.withValues(alpha: 0.16)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 26,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _ArcPainter old) =>
      old.color != color || old.topRight != topRight;
}

class _Ribbons extends StatelessWidget {
  const _Ribbons();
  @override
  Widget build(BuildContext context) => CustomPaint(painter: _RibbonPainter());
}

class _RibbonPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    for (var i = 0; i < 7; i++) {
      final t = i / 6;
      final paint = Paint()
        ..color = Color.lerp(_magenta, _orange, t)!
        ..strokeWidth = 20
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round;
      final top = Path()
        ..moveTo(-30, 30 + i * 16)
        ..quadraticBezierTo(size.width * 0.45, 150 - i * 8,
            size.width + 30, 10 + i * 20);
      canvas.drawPath(top, paint);
      final bottom = Path()
        ..moveTo(-30, size.height - 10 - i * 20)
        ..quadraticBezierTo(size.width * 0.55, size.height - 160 + i * 8,
            size.width + 30, size.height - 40 - i * 16);
      canvas.drawPath(bottom, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
