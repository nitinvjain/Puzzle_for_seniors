import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../config/senior_strings.dart';
import '../../../data/life_fact.dart';
import '../../../data/life_story_builder.dart';
import '../../../data/life_story_templates.dart';
import '../../../providers/life_story_provider.dart';
import '../../../utils/design_system.dart';
import '../../../widgets/tangible.dart';
import '../../core/juice/game_scaffold.dart';

/// Where a family fills in the facts the game will ask about.
///
/// This screen is for the family, not for the player, and it is reached from
/// the settings screen rather than from the game, so nobody wanders into it
/// and reads the answers before being asked them.
class LifeStoryEditorScreen extends ConsumerWidget {
  const LifeStoryEditorScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final s = SeniorStrings.of(context);
    final facts = ref.watch(lifeStoryProvider);
    final playable = LifeStoryBuilder.playableCount(facts);
    final short = LifeStoryBuilder.minimumFacts - playable;

    return GameScaffold(
      title: s.lifeEditorTitle,
      subtitle: short > 0 ? s.lifeNeedMore(short) : s.lifeFilledIn(playable),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(DesignSystem.spaceMD),
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: DesignSystem.spaceMD),
              child: Text(
                s.lifeEditorIntro,
                style: TextStyle(
                  fontSize: DesignSystem.fontSizeSM,
                  fontWeight: FontWeight.w600,
                  color: scheme.onSurface.withValues(alpha: 0.75),
                ),
              ),
            ),
            _action(
              scheme: scheme,
              label: s.lifeAddFromList,
              icon: Icons.format_list_numbered_rounded,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const LifeTemplatePickerScreen(),
                ),
              ),
            ),
            _action(
              scheme: scheme,
              label: s.lifeAddOwn,
              icon: Icons.edit_rounded,
              onTap: () => _addOwn(context, ref),
            ),
            const SizedBox(height: DesignSystem.spaceMD),
            for (final fact in facts)
              _factRow(context, ref, scheme, s, fact),
            const SizedBox(height: DesignSystem.spaceLG),
            _action(
              scheme: scheme,
              label: s.lifeSend,
              icon: Icons.send_rounded,
              onTap: facts.isEmpty ? null : () => _send(context, ref),
            ),
            _action(
              scheme: scheme,
              label: s.lifeReceive,
              icon: Icons.arrow_downward_rounded,
              onTap: () => _receive(context, ref),
            ),
            const SizedBox(height: DesignSystem.spaceLG),
          ],
        ),
      ),
    );
  }

  // --- pieces ---------------------------------------------------------------

  Widget _action({
    required ColorScheme scheme,
    required String label,
    required IconData icon,
    required VoidCallback? onTap,
  }) {
    final dim = onTap == null;
    return Padding(
      padding: const EdgeInsets.only(bottom: DesignSystem.spaceSM),
      child: TangibleButton(
        color: scheme.surface,
        radius: DesignSystem.radiusMD,
        borderWidth: 2.0,
        borderColor: scheme.onSurface.withValues(alpha: dim ? 0.15 : 0.35),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: DesignSystem.spaceMD,
            vertical: DesignSystem.spaceMD,
          ),
          child: Row(
            children: [
              Icon(
                icon,
                size: DesignSystem.fontSizeLG,
                color: scheme.onSurface.withValues(alpha: dim ? 0.3 : 0.8),
              ),
              const SizedBox(width: DesignSystem.spaceSM),
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: DesignSystem.fontSizeMD,
                    fontWeight: FontWeight.w800,
                    color: scheme.onSurface.withValues(alpha: dim ? 0.35 : 1.0),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _factRow(
    BuildContext context,
    WidgetRef ref,
    ColorScheme scheme,
    SeniorStrings s,
    LifeFact fact,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: DesignSystem.spaceSM),
      child: TangibleButton(
        color: scheme.surface,
        radius: DesignSystem.radiusMD,
        borderWidth: 2.0,
        borderColor: scheme.onSurface.withValues(alpha: 0.35),
        onTap: () => _editAnswer(context, ref, fact),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: DesignSystem.spaceMD,
            vertical: DesignSystem.spaceSM,
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      fact.prompt,
                      style: TextStyle(
                        fontSize: DesignSystem.fontSizeSM,
                        fontWeight: FontWeight.w600,
                        color: scheme.onSurface.withValues(alpha: 0.7),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      fact.answer,
                      style: TextStyle(
                        fontSize: DesignSystem.fontSizeMD,
                        fontWeight: FontWeight.w900,
                        color: scheme.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: DesignSystem.spaceSM),
              IconButton(
                tooltip: s.lifeDelete,
                icon: Icon(
                  Icons.remove_circle_outline_rounded,
                  color: scheme.onSurface.withValues(alpha: 0.6),
                ),
                onPressed: () =>
                    ref.read(lifeStoryProvider.notifier).remove(fact.id),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- the things the buttons do --------------------------------------------

  Future<void> _editAnswer(
      BuildContext context, WidgetRef ref, LifeFact fact) async {
    final s = SeniorStrings.of(context);
    final answer = await _askOneLine(
      context,
      title: fact.prompt,
      label: s.lifeAnswerLabel,
      initial: fact.answer,
    );
    if (answer == null || answer.trim().isEmpty) return;
    await ref
        .read(lifeStoryProvider.notifier)
        .update(fact.copyWith(answer: answer.trim()));
  }

  Future<void> _addOwn(BuildContext context, WidgetRef ref) async {
    final s = SeniorStrings.of(context);
    final messenger = ScaffoldMessenger.of(context);

    final prompt = await _askOneLine(
      context,
      title: s.lifeAddOwn,
      label: s.lifeQuestionLabel,
      initial: '',
    );
    if (prompt == null || prompt.trim().isEmpty) return;
    if (!context.mounted) return;

    final answer = await _askOneLine(
      context,
      title: prompt.trim(),
      label: s.lifeAnswerLabel,
      initial: '',
    );
    if (answer == null || answer.trim().isEmpty) return;

    final ok = await ref
        .read(lifeStoryProvider.notifier)
        .add(prompt: prompt, answer: answer);
    if (!ok) {
      messenger.showSnackBar(
        SnackBar(content: Text(s.lifeAlreadyAdded)),
      );
    }
  }

  Future<void> _send(BuildContext context, WidgetRef ref) async {
    final s = SeniorStrings.of(context);
    final text = ref.read(lifeStoryProvider.notifier).export();
    final messenger = ScaffoldMessenger.of(context);

    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(s.lifeSend),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                s.lifeSendHint,
                style: const TextStyle(fontSize: DesignSystem.fontSizeSM),
              ),
              const SizedBox(height: DesignSystem.spaceMD),
              SelectableText(
                text,
                maxLines: 6,
                style: const TextStyle(fontSize: DesignSystem.fontSizeXS),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(s.cancel),
          ),
          TextButton(
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: text));
              if (dialogContext.mounted) Navigator.of(dialogContext).pop();
              messenger.showSnackBar(
                SnackBar(content: Text(s.lifeCopied)),
              );
            },
            child: Text(s.lifeCopy),
          ),
        ],
      ),
    );
  }

  Future<void> _receive(BuildContext context, WidgetRef ref) async {
    final s = SeniorStrings.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final controller = TextEditingController();

    final text = await showDialog<String?>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(s.lifeReceive),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              s.lifeReceiveHint,
              style: const TextStyle(fontSize: DesignSystem.fontSizeSM),
            ),
            const SizedBox(height: DesignSystem.spaceSM),
            TextField(
              controller: controller,
              autofocus: true,
              maxLines: 4,
              style: const TextStyle(fontSize: DesignSystem.fontSizeXS),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(s.cancel),
          ),
          TextButton(
            onPressed: () async {
              final clip = await Clipboard.getData(Clipboard.kTextPlain);
              controller.text = clip?.text ?? '';
            },
            child: Text(s.lifePaste),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(controller.text),
            child: Text(s.save),
          ),
        ],
      ),
    );

    controller.dispose();
    if (text == null || text.trim().isEmpty) return;

    final added = await ref.read(lifeStoryProvider.notifier).import(text);
    final message = added == null
        ? s.lifeImportFailed
        : (added == 0 ? s.lifeImportNothing : s.lifeImported(added));
    messenger.showSnackBar(SnackBar(content: Text(message)));
  }
}

/// The list of ready-made questions.
class LifeTemplatePickerScreen extends ConsumerWidget {
  const LifeTemplatePickerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final s = SeniorStrings.of(context);
    final notifier = ref.read(lifeStoryProvider.notifier);
    // Watched rather than read, so a question ticks over to "Added" the
    // moment it is filled in, without leaving the list.
    ref.watch(lifeStoryProvider);

    return GameScaffold(
      title: s.lifeAddFromList,
      subtitle: s.lifeEditorTitle,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(DesignSystem.spaceMD),
          children: _rows(context, ref, scheme, s, notifier),
        ),
      ),
    );
  }

  /// Built in a loop rather than a collection-for, because a heading has to
  /// appear only when the group changes and that needs somewhere to remember
  /// the last one.
  List<Widget> _rows(
    BuildContext context,
    WidgetRef ref,
    ColorScheme scheme,
    SeniorStrings s,
    LifeStoryNotifier notifier,
  ) {
    final out = <Widget>[];
    var group = '';
    for (final template in lifeTemplates) {
      final here = s.hindi ? template.groupHi : template.groupEn;
      if (here != group) {
        group = here;
        out.add(_heading(here, scheme));
      }
      out.add(_templateRow(context, ref, scheme, s, notifier, template));
    }
    out.add(const SizedBox(height: DesignSystem.spaceLG));
    return out;
  }

  Widget _heading(String text, ColorScheme scheme) => Padding(
        padding: const EdgeInsets.only(
          top: DesignSystem.spaceLG,
          bottom: DesignSystem.spaceSM,
          left: DesignSystem.spaceXS,
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: DesignSystem.fontSizeSM,
            fontWeight: FontWeight.w900,
            letterSpacing: 1.2,
            color: scheme.onSurface.withValues(alpha: 0.65),
          ),
        ),
      );

  Widget _templateRow(
    BuildContext context,
    WidgetRef ref,
    ColorScheme scheme,
    SeniorStrings s,
    LifeStoryNotifier notifier,
    LifeTemplate template,
  ) {
    final prompt = s.hindi ? template.promptHi : template.promptEn;
    final used = notifier.hasPrompt(prompt);

    return Padding(
      padding: const EdgeInsets.only(bottom: DesignSystem.spaceSM),
      child: TangibleButton(
        color: scheme.surface,
        radius: DesignSystem.radiusMD,
        borderWidth: 2.0,
        borderColor: scheme.onSurface.withValues(alpha: used ? 0.15 : 0.35),
        onTap: used ? null : () => _fill(context, ref, s, template, prompt),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: DesignSystem.spaceMD,
            vertical: DesignSystem.spaceMD,
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  prompt,
                  style: TextStyle(
                    fontSize: DesignSystem.fontSizeMD,
                    fontWeight: FontWeight.w800,
                    color:
                        scheme.onSurface.withValues(alpha: used ? 0.35 : 1.0),
                  ),
                ),
              ),
              if (used) ...[
                const SizedBox(width: DesignSystem.spaceSM),
                Icon(
                  Icons.check_circle_rounded,
                  size: DesignSystem.fontSizeLG,
                  color: scheme.onSurface.withValues(alpha: 0.4),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _fill(
    BuildContext context,
    WidgetRef ref,
    SeniorStrings s,
    LifeTemplate template,
    String prompt,
  ) async {
    final answer = await _askOneLine(
      context,
      title: prompt,
      label: s.lifeAnswerLabel,
      initial: '',
    );
    if (answer == null || answer.trim().isEmpty) return;
    await ref.read(lifeStoryProvider.notifier).add(
          prompt: prompt,
          answer: answer,
          note: s.hindi ? template.noteHi : template.noteEn,
          pool: template.pool,
        );
  }
}

/// One line of text, asked for in a dialog. Shared by both screens.
Future<String?> _askOneLine(
  BuildContext context, {
  required String title,
  required String label,
  required String initial,
}) async {
  final controller = TextEditingController(text: initial);
  final s = SeniorStrings.of(context);
  final result = await showDialog<String?>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(
        title,
        style: const TextStyle(fontSize: DesignSystem.fontSizeMD),
      ),
      content: TextField(
        controller: controller,
        autofocus: true,
        maxLength: 60,
        decoration: InputDecoration(hintText: label),
        style: const TextStyle(
          fontSize: DesignSystem.fontSizeLG,
          fontWeight: FontWeight.w700,
        ),
        onSubmitted: (v) => Navigator.of(dialogContext).pop(v),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(),
          child: Text(s.cancel),
        ),
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(controller.text),
          child: Text(s.save),
        ),
      ],
    ),
  );
  controller.dispose();
  return result;
}
