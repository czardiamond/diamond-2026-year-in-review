import '../theme/wrapped_theme.dart';

/// Identifiers for the 9 chapters in Diamond Anyanwu's 2026 Year in Review.
enum ChapterId {
  intro,
  dataLens,
  rubelle,
  certifications,
  badgeGallery,
  pawFolio,
  cookSmart,
  wordPlay,
  dribbble,
  myPiece,
  closing2027,
}

/// Metadata for a single full-screen Wrapped story section.
class WrappedChapter {
  const WrappedChapter({
    required this.id,
    required this.periodLabel,
    required this.title,
    required this.accent,
  });

  final ChapterId id;
  final String periodLabel;
  final String title;
  final ChapterAccent accent;
}

/// Verified links and facts for the 2026 Year in Review.
abstract final class WrappedData {
  static const String ownerName = 'Diamond Anyanwu';
  static const String tagline = 'Lagos — Operations. Content. Product. AI.';

  static const String portfolioUrl =
      'https://diamond-operations-portfolio.vercel.app';
  static const String dribbbleUrl = 'https://dribbble.com/anyanwudiamond';

  static const List<String> dribbbleShots = [
    'CookSmart',
    'PawFolio',
    'Living Study Guide',
    'Inbox Assistant',
  ];

  static const List<WrappedChapter> chapters = [
    WrappedChapter(
      id: ChapterId.intro,
      periodLabel: '2026 YEAR IN REVIEW',
      title: 'MY 2026',
      accent: ChapterAccent.lime,
    ),
    WrappedChapter(
      id: ChapterId.dataLens,
      periodLabel: 'MAY – SEP',
      title: 'DataLens Africa',
      accent: ChapterAccent.violet,
    ),
    WrappedChapter(
      id: ChapterId.rubelle,
      periodLabel: 'OCTOBER',
      title: 'Closing a five-year chapter',
      accent: ChapterAccent.lime,
    ),
    WrappedChapter(
      id: ChapterId.certifications,
      periodLabel: 'NOVEMBER',
      title: '70 Certifications & Badges',
      accent: ChapterAccent.violet,
    ),
    WrappedChapter(
      id: ChapterId.badgeGallery,
      periodLabel: 'THE PROOF',
      title: 'Real badges, real certificates',
      accent: ChapterAccent.lime,
    ),
    WrappedChapter(
      id: ChapterId.pawFolio,
      periodLabel: 'NOVEMBER',
      title: 'PawFolio',
      accent: ChapterAccent.lime,
    ),
    WrappedChapter(
      id: ChapterId.cookSmart,
      periodLabel: 'DECEMBER',
      title: 'CookSmart',
      accent: ChapterAccent.violet,
    ),
    WrappedChapter(
      id: ChapterId.wordPlay,
      periodLabel: 'BUILD HIGHLIGHT',
      title: 'Word-play',
      accent: ChapterAccent.lime,
    ),
    WrappedChapter(
      id: ChapterId.dribbble,
      periodLabel: 'DECEMBER',
      title: 'Dribbble',
      accent: ChapterAccent.lime,
    ),
    WrappedChapter(
      id: ChapterId.myPiece,
      periodLabel: 'ALL YEAR',
      title: 'My Piece',
      accent: ChapterAccent.violet,
    ),
    WrappedChapter(
      id: ChapterId.closing2027,
      periodLabel: 'NEXT',
      title: '2027',
      accent: ChapterAccent.lime,
    ),
  ];
}
