import 'dart:async';
import 'package:flutter/material.dart';
import 'package:TradeZentrum/src/core/offline/sync_service.dart';
import 'package:TradeZentrum/src/core/offline/offline_queue_service.dart';

/// Widget that shows sync status indicator
class SyncStatusIndicator extends StatefulWidget {
  final Widget? child;
  final bool showBadge;
  final bool showIcon;

  const SyncStatusIndicator({
    super.key,
    this.child,
    this.showBadge = true,
    this.showIcon = true,
  });

  @override
  State<SyncStatusIndicator> createState() => _SyncStatusIndicatorState();
}

class _SyncStatusIndicatorState extends State<SyncStatusIndicator>
    with SingleTickerProviderStateMixin {
  final SyncService _syncService = SyncService();
  final OfflineQueueService _queueService = OfflineQueueService();

  late AnimationController _animationController;
  StreamSubscription<SyncStatus>? _statusSubscription;
  StreamSubscription<List>? _queueSubscription;

  SyncStatus _status = SyncStatus.idle;
  int _pendingCount = 0;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );

    _status = _syncService.currentStatus;
    _loadPendingCount();

    _statusSubscription = _syncService.syncStatusStream.listen((status) {
      if (mounted) {
        setState(() => _status = status);
        if (status == SyncStatus.syncing) {
          _animationController.repeat();
        } else {
          _animationController.stop();
        }
      }
    });

    _queueSubscription = _queueService.queueStream.listen((queue) {
      if (mounted) {
        setState(() => _pendingCount = queue.length);
      }
    });
  }

  Future<void> _loadPendingCount() async {
    final count = await _queueService.pendingCount;
    if (mounted) {
      setState(() => _pendingCount = count);
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    _statusSubscription?.cancel();
    _queueSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.showIcon && !widget.showBadge) {
      return widget.child ?? const SizedBox.shrink();
    }

    final icon = _buildIcon();

    if (widget.child != null) {
      return Stack(
        clipBehavior: Clip.none,
        children: [
          widget.child!,
          if (_pendingCount > 0 && widget.showBadge)
            Positioned(
              right: -8,
              top: -8,
              child: _buildBadge(),
            ),
        ],
      );
    }

    if (!widget.showIcon) return const SizedBox.shrink();

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        icon,
        if (_pendingCount > 0 && widget.showBadge) ...[
          const SizedBox(width: 4),
          _buildBadge(),
        ],
      ],
    );
  }

  Widget _buildIcon() {
    switch (_status) {
      case SyncStatus.syncing:
        return RotationTransition(
          turns: _animationController,
          child: const Icon(
            Icons.sync,
            color: Colors.orange,
            size: 20,
          ),
        );
      case SyncStatus.pending:
        return const Icon(
          Icons.cloud_upload_outlined,
          color: Colors.orange,
          size: 20,
        );
      case SyncStatus.synced:
        return const Icon(
          Icons.cloud_done,
          color: Colors.green,
          size: 20,
        );
      case SyncStatus.error:
        return const Icon(
          Icons.cloud_off,
          color: Colors.red,
          size: 20,
        );
      case SyncStatus.idle:
        return const SizedBox.shrink();
    }
  }

  Widget _buildBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.orange,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        '$_pendingCount',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

/// Simple inline sync status text
class SyncStatusText extends StatefulWidget {
  const SyncStatusText({super.key});

  @override
  State<SyncStatusText> createState() => _SyncStatusTextState();
}

class _SyncStatusTextState extends State<SyncStatusText> {
  final SyncService _syncService = SyncService();
  final OfflineQueueService _queueService = OfflineQueueService();

  StreamSubscription<SyncStatus>? _statusSubscription;
  SyncStatus _status = SyncStatus.idle;
  int _pendingCount = 0;

  @override
  void initState() {
    super.initState();
    _status = _syncService.currentStatus;
    _loadPendingCount();

    _statusSubscription = _syncService.syncStatusStream.listen((status) {
      if (mounted) setState(() => _status = status);
    });

    _queueService.queueStream.listen((queue) {
      if (mounted) setState(() => _pendingCount = queue.length);
    });
  }

  Future<void> _loadPendingCount() async {
    final count = await _queueService.pendingCount;
    if (mounted) setState(() => _pendingCount = count);
  }

  @override
  void dispose() {
    _statusSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_pendingCount == 0 && _status == SyncStatus.idle) {
      return const SizedBox.shrink();
    }

    String text;
    Color color;

    switch (_status) {
      case SyncStatus.syncing:
        text = 'Syncing...';
        color = Colors.orange;
        break;
      case SyncStatus.pending:
        text = '$_pendingCount pending';
        color = Colors.orange;
        break;
      case SyncStatus.synced:
        text = 'Synced';
        color = Colors.green;
        break;
      case SyncStatus.error:
        text = 'Sync error';
        color = Colors.red;
        break;
      case SyncStatus.idle:
        return const SizedBox.shrink();
    }

    return Text(
      text,
      style: TextStyle(
        color: color,
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}
