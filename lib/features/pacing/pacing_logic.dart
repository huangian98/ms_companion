import '../../core/database/app_database.dart';

enum TaskPriority {
  must('must', 'Must Do', 0),
  nice('nice', 'Nice to Do', 1),
  defer('defer', 'Can Delegate / Defer', 2);

  const TaskPriority(this.id, this.label, this.sortOrder);

  final String id;
  final String label;
  final int sortOrder;

  static TaskPriority fromId(String id) {
    return TaskPriority.values.firstWhere(
      (p) => p.id == id,
      orElse: () => TaskPriority.must,
    );
  }
}

class SupportMessageTemplate {
  const SupportMessageTemplate({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.message,
  });

  final String id;
  final String title;
  final String subtitle;
  final String message;
}

class PacingLogic {
  /// Sums estimated spoons for incomplete tasks + actual/estimated spoons for completed tasks.
  static int plannedSpoons(List<PacingTask> tasks) {
    return tasks.fold<int>(
      0,
      (sum, t) =>
          sum +
          (t.isCompleted
              ? (t.actualSpoons ?? t.estimatedSpoons)
              : t.estimatedSpoons),
    );
  }

  static bool isOverBudget(int planned, int budget) {
    return budget > 0 && planned > budget;
  }

  /// Sorts tasks with incomplete first, then priority (Must -> Nice -> Defer), then newest.
  static List<PacingTask> sortByPriority(List<PacingTask> tasks) {
    final copy = List<PacingTask>.from(tasks);
    copy.sort((a, b) {
      if (a.isCompleted != b.isCompleted) {
        return a.isCompleted ? 1 : -1;
      }
      final pa = TaskPriority.fromId(a.priority).sortOrder;
      final pb = TaskPriority.fromId(b.priority).sortOrder;
      if (pa != pb) return pa.compareTo(pb);
      return b.id.compareTo(a.id);
    });
    return copy;
  }

  /// Returns incomplete tasks marked as Nice to Do or Can Delegate / Defer.
  static List<PacingTask> deferrableTasks(List<PacingTask> tasks) {
    return tasks
        .where(
          (t) =>
              !t.isCompleted &&
              TaskPriority.fromId(t.priority) != TaskPriority.must,
        )
        .toList();
  }

  /// Adjusts estimated spoons based on perceived effort ('easier', 'expected', 'harder').
  static int calibrateActualSpoons(int estimated, String rating) {
    return switch (rating) {
      'easier' => (estimated - 1).clamp(1, 20),
      'harder' => (estimated + 1).clamp(1, 20),
      _ => estimated.clamp(1, 20),
    };
  }

  /// Builds a gentle, shareable status message to communicate invisible MS fatigue.
  static String buildEnergyShareMessage({
    required int remainingSpoons,
    required int budget,
    required bool heatWarning,
    required bool lowSpoon,
  }) {
    final safeRem = remainingSpoons.clamp(0, budget);
    final modeNote = lowSpoon
        ? 'I am in Low-Spoon rest mode today.'
        : 'Pacing my energy carefully today.';
    final heatNote = heatWarning
        ? ' Warm weather is adding extra MS heat fatigue today.'
        : '';
    return 'Energy update: $safeRem/$budget spoons left today. $modeNote$heatNote';
  }

  /// Ready-to-send low-spoon support & delegation templates for companions/helpers.
  static List<SupportMessageTemplate> buildSupportTemplates({
    required int remainingSpoons,
    required int budget,
    required bool heatWarning,
    required bool lowSpoon,
    String? delegatableTaskTitle,
  }) {
    final safeRem = remainingSpoons.clamp(0, budget);
    final taskPhrase =
        (delegatableTaskTitle != null && delegatableTaskTitle.trim().isNotEmpty)
            ? '"${delegatableTaskTitle.trim()}"'
            : 'one errand or chore';
    final statusMsg = buildEnergyShareMessage(
      remainingSpoons: safeRem,
      budget: budget,
      heatWarning: heatWarning,
      lowSpoon: lowSpoon,
    );

    return [
      SupportMessageTemplate(
        id: 'status',
        title: 'Share Energy Status',
        subtitle: 'Gentle update on your spoons and pacing today',
        message: statusMsg,
      ),
      SupportMessageTemplate(
        id: 'ask_help',
        title: 'Ask for Help with a Task',
        subtitle: 'Request support with $taskPhrase',
        message:
            'Hi! My MS fatigue is running high today ($safeRem/$budget spoons left). Could you help me with $taskPhrase today so I can pace my energy?',
      ),
      SupportMessageTemplate(
        id: 'raincheck',
        title: 'Gentle Raincheck / Reschedule',
        subtitle: 'Pause plans guilt-free while still staying connected',
        message:
            'Hey! I need to save spoons and rest today ($safeRem/$budget spoons left). Can we move our plans to a day when I have steadier energy? Thank you for understanding!',
      ),
      SupportMessageTemplate(
        id: 'quiet_checkin',
        title: 'Quiet Low-Spoon Check-In',
        subtitle: 'Let a loved one know you are resting offline',
        message:
            'Quick low-spoon check-in: I am taking a quiet rest and cooling break today ($safeRem/$budget spoons left). No need to reply right away — just keeping you in the loop!',
      ),
    ];
  }
}
