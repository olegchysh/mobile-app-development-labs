import 'package:material_ui/material_ui.dart';
import 'package:my_project/counter_logic.dart';

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  final TextEditingController _controller = TextEditingController();
  int _counter = 0;
  String? _errorText;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final newValue = applyInput(_counter, _controller.text);

    if (newValue == null) {
      setState(() {
        _errorText = 'Введіть ціле число або "$resetCommand"';
      });
      return;
    }

    setState(() {
      _counter = newValue;
      _errorText = null;
    });
    _controller.clear();
  }

  void _clearError() {
    if (_errorText != null) {
      setState(() {
        _errorText = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Інтерактивний лічильник')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Поточне значення',
                  textAlign: TextAlign.center,
                  style: textTheme.titleMedium,
                ),
                Text(
                  '$_counter',
                  key: const Key('counter'),
                  textAlign: TextAlign.center,
                  style: textTheme.displayLarge,
                ),
                const SizedBox(height: 32),
                TextField(
                  controller: _controller,
                  autocorrect: false,
                  textInputAction: TextInputAction.done,
                  decoration: InputDecoration(
                    border: const OutlineInputBorder(),
                    labelText: 'Ціле число або команда',
                    hintText: 'Наприклад, 5 або -3',
                    errorText: _errorText,
                  ),
                  onChanged: (_) => _clearError(),
                  onSubmitted: (_) => _submit(),
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: _submit,
                  child: const Text('Застосувати'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
