class Subject {
  final String title;
  final String questionsLabel;
  final String emoji; // Vaqtincha emoji ishlatilgan — keyinchalik Figma'dagi
  // haqiqiy 3D iconkalarni assets/icons/ papkasiga qo'yib shu joyga ulash mumkin.

  const Subject({
    required this.title,
    required this.questionsLabel,
    required this.emoji,
  });
}

const List<Subject> subjects = [
  Subject(title: 'Maths', questionsLabel: '10 questions', emoji: '🧮'),
  Subject(title: 'Chemical', questionsLabel: '10 questions', emoji: '🧪'),
  Subject(title: 'Physical', questionsLabel: '10 questions', emoji: '📘'),
  Subject(title: 'Biological', questionsLabel: '10 questions', emoji: '🧬'),
  Subject(title: 'Art', questionsLabel: '10 questions', emoji: '🎨'),
  Subject(title: 'Music', questionsLabel: '10 questions', emoji: '🎵'),
];
