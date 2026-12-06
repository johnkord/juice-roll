import 'dart:async';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../i18n/strings.g.dart';
import '../../models/session.dart';
import '../shared/dialog_components.dart';

enum _SessionTransferAction { backupAll, importBackup }

/// A bottom sheet for selecting or managing sessions.
class SessionSelectorSheet extends StatelessWidget {
  final List<Session> sessions;
  final Session? currentSession;
  final Future<void> Function(Session) onSelectSession;
  final Future<void> Function(Session) onShowDetails;
  final Future<void> Function(Session) onShowSettings;
  final Future<void> Function(Session) onDeleteSession;
  final VoidCallback onNewSession;
  final Future<void> Function() onImportSession;
  final Future<void> Function() onBackupAll;
  final Future<void> Function() onImportBackup;

  const SessionSelectorSheet({
    super.key,
    required this.sessions,
    required this.currentSession,
    required this.onSelectSession,
    required this.onShowDetails,
    required this.onShowSettings,
    required this.onDeleteSession,
    required this.onNewSession,
    required this.onImportSession,
    required this.onBackupAll,
    required this.onImportBackup,
  });

  String _formatDate(Translations t, DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);

    if (diff.inMinutes < 1) {
      return t.common.relativeTime.justNow;
    } else if (diff.inHours < 1) {
      return t.common.relativeTime.minutesAgo(n: diff.inMinutes);
    } else if (diff.inDays < 1) {
      return t.common.relativeTime.hoursAgo(n: diff.inHours);
    } else if (diff.inDays < 7) {
      return t.common.relativeTime.daysAgo(n: diff.inDays);
    } else {
      return DateFormat.yMd(t.$meta.locale.languageTag).format(date);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.7,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle bar
          Container(
            margin: const EdgeInsets.only(top: 12, bottom: 8),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[400],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          // Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Text(
                  t.sessions.selector.title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                TextButton.icon(
                  onPressed: () => unawaited(onImportSession()),
                  icon: const Icon(Icons.download, size: 18),
                  label: Text(t.sessions.selector.importButton),
                ),
                PopupMenuButton<_SessionTransferAction>(
                  tooltip: t.sessions.selector.backupOptions,
                  onSelected: (action) {
                    Navigator.pop(context);
                    switch (action) {
                      case _SessionTransferAction.backupAll:
                        unawaited(onBackupAll());
                      case _SessionTransferAction.importBackup:
                        unawaited(onImportBackup());
                    }
                  },
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      value: _SessionTransferAction.backupAll,
                      child: ListTile(
                        leading: const Icon(Icons.file_upload_outlined),
                        title: Text(context.t.sessions.selector.backupAll),
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                    PopupMenuItem(
                      value: _SessionTransferAction.importBackup,
                      child: ListTile(
                        leading: const Icon(Icons.settings_backup_restore),
                        title: Text(context.t.sessions.selector.importBackup),
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          // New Session button
          ListTile(
            leading: const CircleAvatar(
              backgroundColor: Colors.green,
              child: Icon(Icons.add, color: Colors.white),
            ),
            title: Text(t.sessions.selector.newSession),
            subtitle: Text(t.sessions.selector.newSessionSubtitle),
            onTap: () {
              Navigator.pop(context);
              onNewSession();
            },
          ),
          const Divider(height: 1),
          // Session list
          Flexible(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: sessions.length,
              itemBuilder: (context, index) {
                final session = sessions[index];
                final isSelected = session.id == currentSession?.id;

                return Dismissible(
                  key: Key(session.id),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  confirmDismiss: (direction) async {
                    return await showDialog<bool>(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: Text(context.t.sessions.delete.title),
                            content: Text(
                              isSelected
                                  ? context.t.sessions.delete.confirmCurrent(
                                      name: session.name,
                                      n: session.rollCount,
                                    )
                                  : context.t.sessions.delete.confirm(
                                      name: session.name,
                                      n: session.rollCount,
                                    ),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context, false),
                                child: Text(context.t.common.cancel),
                              ),
                              TextButton(
                                onPressed: () => Navigator.pop(context, true),
                                style: TextButton.styleFrom(
                                    foregroundColor: Colors.red),
                                child: Text(context.t.sessions.delete.button),
                              ),
                            ],
                          ),
                        ) ??
                        false;
                  },
                  onDismissed: (direction) {
                    unawaited(onDeleteSession(session));
                  },
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor:
                          isSelected ? Colors.blue : Colors.grey[700],
                      child: isSelected
                          ? const Icon(Icons.check, color: Colors.white)
                          : Text(
                              session.name.isNotEmpty
                                  ? session.name[0].toUpperCase()
                                  : '?',
                              style: const TextStyle(color: Colors.white),
                            ),
                    ),
                    title: Text(
                      session.name,
                      style: TextStyle(
                        fontWeight:
                            isSelected ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                    subtitle: Text(
                      t.sessions.selector.rollsAndDate(
                        n: session.rollCount,
                        date: _formatDate(t, session.lastAccessedAt),
                      ),
                      style: TextStyle(
                        color: Colors.grey[500],
                        fontSize: 12,
                      ),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.settings, size: 20),
                          tooltip: t.sessions.selector.settingsTooltip,
                          onPressed: () {
                            Navigator.pop(context);
                            unawaited(onShowSettings(session));
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.info_outline),
                          tooltip: t.sessions.selector.detailsTooltip,
                          onPressed: () {
                            Navigator.pop(context);
                            unawaited(onShowDetails(session));
                          },
                        ),
                      ],
                    ),
                    selected: isSelected,
                    onTap: () {
                      Navigator.pop(context);
                      if (!isSelected) {
                        unawaited(onSelectSession(session));
                      }
                    },
                  ),
                );
              },
            ),
          ),
          // Footer with session count
          Container(
            padding: const EdgeInsets.all(16),
            child: Text(
              t.sessions.selector.sessionCount(n: sessions.length),
              style: TextStyle(
                color: Colors.grey[500],
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Dialog for viewing and managing session details.
class SessionDetailsDialog extends StatefulWidget {
  final Session session;
  final bool isCurrentSession;
  final Future<bool> Function(Session) onUpdate;
  final Future<bool> Function() onDelete;
  final Future<void> Function() onExport;
  final Future<void> Function()? onShowSettings;

  const SessionDetailsDialog({
    super.key,
    required this.session,
    required this.isCurrentSession,
    required this.onUpdate,
    required this.onDelete,
    required this.onExport,
    this.onShowSettings,
  });

  @override
  State<SessionDetailsDialog> createState() => _SessionDetailsDialogState();
}

class _SessionDetailsDialogState extends State<SessionDetailsDialog> {
  late TextEditingController _nameController;
  late TextEditingController _notesController;
  bool _isEditing = false;
  bool _isDeleting = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.session.name);
    _notesController = TextEditingController(text: widget.session.notes ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  String _formatFullDate(Translations t, DateTime date) {
    final locale = t.$meta.locale.languageTag;
    return t.common.dateAtTime(
      date: DateFormat.yMMMd(locale).format(date),
      time: DateFormat.jm(locale).format(date),
    );
  }


  Future<void> _saveChanges() async {
    final updatedSession = widget.session.copyWith(
      name: _nameController.text.trim().isEmpty
          ? widget.session.name
          : _nameController.text.trim(),
      notes: _notesController.text.trim(),
    );
    final updated = await widget.onUpdate(updatedSession);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(updated
              ? context.t.sessions.details.updated
              : context.t.sessions.details.notUpdated),
          backgroundColor: updated ? null : Colors.red,
        ),
      );
      if (updated) {
        setState(() => _isEditing = false);
      }
    }
  }

  Future<void> _confirmDelete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.t.sessions.delete.title),
        content: Text(
          widget.isCurrentSession
              ? context.t.sessions.delete.confirmCurrent(
                  name: widget.session.name,
                  n: widget.session.rollCount,
                )
              : context.t.sessions.delete.confirm(
                  name: widget.session.name,
                  n: widget.session.rollCount,
                ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(context.t.common.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: Text(context.t.sessions.delete.button),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      setState(() => _isDeleting = true);
      final deleted = await widget.onDelete();
      if (mounted) {
        if (deleted) {
          Navigator.pop(context);
        } else {
          setState(() => _isDeleting = false);
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    return AlertDialog(
      title: Row(
        children: [
          Expanded(
            child: _isEditing
                ? TextField(
                    controller: _nameController,
                    decoration: InputDecoration(
                      labelText: t.sessions.details.nameLabel,
                      border: OutlineInputBorder(),
                    ),
                    autofocus: true,
                  )
                : Text(widget.session.name),
          ),
          if (!_isEditing)
            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: () => setState(() => _isEditing = true),
            ),
        ],
      ),
      contentPadding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
      content: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.6,
          maxWidth: 350,
        ),
        child: ScrollableDialogContent(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Stats
              SectionHeader(
                  icon: Icons.analytics, title: t.sessions.details.statsTitle),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey[900],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    DetailRow(
                      icon: Icons.casino,
                      label: t.sessions.details.rolls,
                      value: '${widget.session.rollCount}',
                    ),
                    const SizedBox(height: 8),
                    DetailRow(
                      icon: Icons.storage,
                      label: t.sessions.details.maxRolls,
                      value: widget.session.maxRollsPerSession != null
                          ? '${widget.session.maxRollsPerSession}'
                          : t.sessions.details.unlimited,
                    ),
                    const SizedBox(height: 8),
                    DetailRow(
                      icon: Icons.calendar_today,
                      label: t.sessions.details.created,
                      value: _formatFullDate(t, widget.session.createdAt),
                    ),
                    const SizedBox(height: 8),
                    DetailRow(
                      icon: Icons.access_time,
                      label: t.sessions.details.lastPlayed,
                      value: _formatFullDate(t, widget.session.lastAccessedAt),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // Notes
              SectionHeader(
                  icon: Icons.notes, title: t.sessions.details.notesTitle),
              const SizedBox(height: 8),
              if (_isEditing)
                TextField(
                  controller: _notesController,
                  decoration: InputDecoration(
                    hintText: t.sessions.details.notesHint,
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 3,
                )
              else
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey[850],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey[700]!),
                  ),
                  child: Text(
                    (widget.session.notes ?? '').isEmpty
                        ? t.sessions.details.noNotes
                        : widget.session.notes!,
                    style: TextStyle(
                      color: (widget.session.notes ?? '').isEmpty
                          ? Colors.grey[500]
                          : Colors.white,
                      fontStyle: (widget.session.notes ?? '').isEmpty
                          ? FontStyle.italic
                          : FontStyle.normal,
                    ),
                  ),
                ),
              const SizedBox(height: 16),
              // Action buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => unawaited(widget.onExport()),
                      icon: const Icon(Icons.copy, size: 18),
                      label: Text(t.sessions.details.export),
                    ),
                  ),
                  if (widget.onShowSettings != null) ...[
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          Navigator.pop(context);
                          unawaited(widget.onShowSettings!());
                        },
                        icon: const Icon(Icons.settings, size: 18),
                        label: Text(t.sessions.details.settings),
                      ),
                    ),
                  ],
                ],
              ),
              if (widget.isCurrentSession)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    t.sessions.details.currentSession,
                    style: TextStyle(
                      color: Colors.blue[300],
                      fontSize: 12,
                      fontStyle: FontStyle.italic,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
            ],
          ),
        ),
      ),
      actions: [
        if (!_isDeleting)
          TextButton.icon(
            onPressed: _confirmDelete,
            icon: const Icon(Icons.delete, size: 18),
            label: Text(t.sessions.delete.button),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
          ),
        if (_isDeleting)
          const SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        const Spacer(),
        if (_isEditing) ...[
          TextButton(
            onPressed: () {
              _nameController.text = widget.session.name;
              _notesController.text = widget.session.notes ?? '';
              setState(() => _isEditing = false);
            },
            child: Text(t.common.cancel),
          ),
          ElevatedButton(
            onPressed: _saveChanges,
            child: Text(t.sessions.details.save),
          ),
        ] else
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(t.common.close),
          ),
      ],
    );
  }
}
