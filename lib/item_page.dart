import 'package:material_ui/material_ui.dart';

class ItemPage extends StatelessWidget {
  const ItemPage({super.key});

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      child: Container(
        decoration: BoxDecoration(border: BoxBorder.all(color: Colors.red)),
      ),
    );
  }
}
