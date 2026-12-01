import 'package:labs_week8/widgets/task_scaffold.dart';
import 'package:material_ui/material_ui.dart';

class const Task2Page({super.key}) extends StatefulWidget {
  @override
  State<Task2Page> createState() => _Task2PageState();
}

class _Task2PageState()
    extends State<Task2Page>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1500),
  );

  late final _curved = CurvedAnimation(
    parent: _controller,
    curve: Curves.easeInOut,
  );

  late final _scale = Tween<double>(begin: 0.8, end: 1.2).animate(_curved);
  late final _opacity = Tween<double>(begin: 0.4, end: 1).animate(_curved);

  void _play() => _controller.repeat(reverse: true);

  void _pause() => _controller.stop();

  void _reset() => _controller.reset();

  @override
  void dispose() {
    _curved.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TaskScaffold(
      actions: [
        ActionButton(
          label: 'Play',
          icon: Icons.play_arrow,
          onPressed: _play,
          isPrimary: true,
        ),
        ActionButton(label: 'Pause', icon: Icons.pause, onPressed: _pause),
        ActionButton(label: 'Reset', icon: Icons.refresh, onPressed: _reset),
      ],
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _StatusIndicator(scale: _scale.value, opacity: _opacity.value),
              const SizedBox(height: 48),
              _Progress(value: _controller.value, status: _controller.status),
            ],
          );
        },
      ),
    );
  }
}

class const _StatusIndicator({
  required final double scale,
  required final double opacity,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.of(context);

    return Transform.scale(
      scale: scale,
      child: Opacity(
        opacity: opacity,
        child: Container(
          width: 140,
          height: 140,
          decoration: ShapeDecoration(
            color: colorScheme.primary,
            shape: MaterialShapeBorder(shape: MaterialShapes.softBurst),
          ),
          child: Icon(Icons.favorite, color: colorScheme.onPrimary, size: 56),
        ),
      ),
    );
  }
}

class const _Progress({
  required final double value,
  required final AnimationStatus status,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.of(context);
    final style = TextTheme.of(context).labelLarge?.copyWith(
      color: colorScheme.onSurfaceVariant,
      fontFeatures: const [FontFeature.tabularFigures()],
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(width: 200, child: LinearProgressIndicator(value: value)),
        const SizedBox(height: 16),
        Text('Value: ${value.toStringAsFixed(3)}', style: style),
        Text('Status: ${status.name}', style: style),
      ],
    );
  }
}
