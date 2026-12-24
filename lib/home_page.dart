import 'package:games_played/helper/rating.dart';
import 'package:games_played/helper/timeframe.dart';
import 'package:games_played/widgets/list_item.dart';
import 'package:material_ui/material_ui.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.title});
  final String title;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 5,
            children: [
              ListItem(
                name: 'name',
                timeframe: Timeframe(),
                duration: 1,
                rating: Rating(),
              ),
              ListItem(
                name: 'name',
                timeframe: Timeframe(),
                duration: 1,
                rating: Rating(),
              ),
              ListItem(
                name: 'name',
                timeframe: Timeframe(),
                duration: 1,
                rating: Rating(),
              ),
              ListItem(
                name: 'name',
                timeframe: Timeframe(),
                duration: 1,
                rating: Rating(),
              ),
              ListItem(
                name: 'name',
                timeframe: Timeframe(),
                duration: 1,
                rating: Rating(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
