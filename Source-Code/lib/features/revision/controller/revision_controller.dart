import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/revision_catalog.dart';
import '../models/revision_chapter.dart';
import '../models/revision_subject.dart';

class RevisionController extends ChangeNotifier {
  static const _completedKey = 'revisa.completed_topic_ids';

  Set<String> _completedIds = {};
  bool _isLoaded = false;

  bool get isLoaded => _isLoaded;

  List<RevisionSubject> get subjects => revisionCatalog.map((subject) {
    final chapters = subject.chapters.map((chapter) {
      final topics = chapter.topics.map((topic) {
        return topic.copyWith(isCompleted: _completedIds.contains(topic.id));
      }).toList();
      return RevisionChapter(
        id: chapter.id,
        title: chapter.title,
        topics: topics,
      );
    }).toList();
    return RevisionSubject(
      id: subject.id,
      name: subject.name,
      description: subject.description,
      icon: subject.icon,
      chapters: chapters,
    );
  }).toList();

  int get totalTopics =>
      revisionCatalog.fold(0, (total, subject) => total + subject.totalTopics);

  int get completedTopics => _completedIds.length;

  double get progress => totalTopics == 0 ? 0 : completedTopics / totalTopics;

  Future<void> load() async {
    final preferences = await SharedPreferences.getInstance();
    final stored = preferences.getString(_completedKey);
    if (stored != null && stored.isNotEmpty) {
      try {
        final decoded = jsonDecode(stored);
        if (decoded is List) {
          _completedIds = decoded.whereType<String>().toSet();
        }
      } on FormatException {
        _completedIds = {};
      }
    }
    _isLoaded = true;
    notifyListeners();
  }

  Future<void> setTopicCompleted(String topicId, bool isCompleted) async {
    if (isCompleted) {
      _completedIds.add(topicId);
    } else {
      _completedIds.remove(topicId);
    }
    notifyListeners();
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(
      _completedKey,
      jsonEncode(_completedIds.toList()..sort()),
    );
  }

  Future<void> resetProgress() async {
    _completedIds = {};
    notifyListeners();
    final preferences = await SharedPreferences.getInstance();
    await preferences.remove(_completedKey);
  }
}
