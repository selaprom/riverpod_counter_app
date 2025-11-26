import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final counterProvider = StateProvider<int>((ref) => 0);

class HomeView extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(counterProvider);
    return Scaffold(appBar: _buildAppBar, body: _buildBody(count, ref));
  }

  get _buildAppBar => AppBar(
    title: Text(
      "Counter Provider",
      style: TextStyle(fontWeight: FontWeight.bold),
    ),
    centerTitle: true,
  );
  Widget _buildBody(int count, WidgetRef ref) => Center(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "This Is Counter App",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
        ),
        Text("Press button below to increase number"),
        SizedBox(height: 40),
        Text(
          "Counter: $count",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
        ),
        SizedBox(height: 40),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 10,
          children: [
            ElevatedButton(
              onPressed: () {
                ref.read(counterProvider.notifier).state--;
                if (ref.read(counterProvider.notifier).state < 0) {
                  ref.read(counterProvider.notifier).state = 0;
                }
              },
              child: Text(
                "Sub(-)",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                ref.read(counterProvider.notifier).state++;
                if (ref.read(counterProvider.notifier).state < 0) {
                  ref.read(counterProvider.notifier).state = 0;
                }
              },
              child: Text(
                "Add(+)",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}
