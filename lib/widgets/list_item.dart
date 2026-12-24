import 'package:games_played/helper/rating.dart';
import 'package:games_played/helper/timeframe.dart';
import 'package:material_ui/material_ui.dart';

class ListItem extends StatelessWidget {
  const ListItem({
    super.key,
    required this.name,
    required this.timeframe,
    required this.duration,
    required this.rating,
  });

  final String name;
  final Timeframe timeframe;
  final double duration;
  final Rating rating;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: const Color.fromARGB(255, 226, 62, 62),
          width: 2.0,
        ),
      ),
      child: SizedBox(
        height: 300,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [Text('1'), Text('2'), Text('3'), Text('4')],
        ),
      ),
    );
  }
}
