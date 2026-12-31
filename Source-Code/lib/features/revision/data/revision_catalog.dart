import '../models/revision_chapter.dart';
import '../models/revision_subject.dart';
import '../models/revision_topic.dart';

const revisionCatalog = <RevisionSubject>[
  RevisionSubject(
    id: 'mathematics',
    name: 'Mathematics',
    description: 'Formulae, problem solving, and proofs',
    icon: SubjectIcon.mathematics,
    chapters: [
      RevisionChapter(
        id: 'math-algebra',
        title: 'Algebra',
        topics: [
          RevisionTopic(
            id: 'math-algebra-quadratic',
            title: 'Quadratic equations',
          ),
          RevisionTopic(
            id: 'math-algebra-sequences',
            title: 'Sequences and series',
          ),
          RevisionTopic(id: 'math-algebra-polynomials', title: 'Polynomials'),
          RevisionTopic(id: 'math-algebra-practice', title: 'Mixed practice'),
        ],
      ),
      RevisionChapter(
        id: 'math-calculus',
        title: 'Calculus',
        topics: [
          RevisionTopic(id: 'math-calculus-limits', title: 'Limits'),
          RevisionTopic(id: 'math-calculus-derivatives', title: 'Derivatives'),
          RevisionTopic(id: 'math-calculus-integrals', title: 'Integrals'),
        ],
      ),
    ],
  ),
  RevisionSubject(
    id: 'science',
    name: 'Science',
    description: 'Physics, chemistry, and biology',
    icon: SubjectIcon.science,
    chapters: [
      RevisionChapter(
        id: 'science-physics',
        title: 'Motion and Forces',
        topics: [
          RevisionTopic(id: 'science-physics-newton', title: 'Newton’s laws'),
          RevisionTopic(id: 'science-physics-work', title: 'Work and energy'),
          RevisionTopic(id: 'science-physics-momentum', title: 'Momentum'),
        ],
      ),
      RevisionChapter(
        id: 'science-chemistry',
        title: 'Atomic Structure',
        topics: [
          RevisionTopic(
            id: 'science-chemistry-atoms',
            title: 'Atoms and isotopes',
          ),
          RevisionTopic(
            id: 'science-chemistry-bonding',
            title: 'Chemical bonding',
          ),
        ],
      ),
    ],
  ),
  RevisionSubject(
    id: 'history',
    name: 'History',
    description: 'Events, timelines, and historical analysis',
    icon: SubjectIcon.history,
    chapters: [
      RevisionChapter(
        id: 'history-modern',
        title: 'Modern History',
        topics: [
          RevisionTopic(
            id: 'history-modern-industrial',
            title: 'Industrial revolution',
          ),
          RevisionTopic(id: 'history-modern-world-war', title: 'World wars'),
          RevisionTopic(id: 'history-modern-timeline', title: 'Key timeline'),
        ],
      ),
    ],
  ),
  RevisionSubject(
    id: 'language',
    name: 'Language',
    description: 'Reading, writing, and grammar',
    icon: SubjectIcon.language,
    chapters: [
      RevisionChapter(
        id: 'language-grammar',
        title: 'Grammar',
        topics: [
          RevisionTopic(id: 'language-grammar-tenses', title: 'Tenses'),
          RevisionTopic(id: 'language-grammar-clauses', title: 'Clauses'),
          RevisionTopic(
            id: 'language-grammar-punctuation',
            title: 'Punctuation',
          ),
        ],
      ),
    ],
  ),
];
