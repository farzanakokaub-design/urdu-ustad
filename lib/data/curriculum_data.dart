import '../models/curriculum_models.dart';
import 'curriculum_data_1_4.dart';
import 'curriculum_data_5_8.dart';

final List<GradeLevel> kAllGrades = [...kGrades1To4, ...kGrades5To8];

final List<FlashCardItem> kAllFlashcards = [
  for (final grade in kAllGrades) ...grade.flashcards,
];
