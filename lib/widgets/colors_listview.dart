import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notesapp/cubits/add_note_cubit/add_note_cubit.dart';

class ColorItem extends StatelessWidget {
  final Color color;
  final bool isSelected;

  const ColorItem({
    super.key,
    required this.color,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: isSelected ? 35 : 30, // Increase size if selected
      backgroundColor: color,
      child: isSelected
          ? const Icon(Icons.check, color: Colors.white) // Add a checkmark if selected
          : null,
    );
  }
}

class ColorsListview extends StatefulWidget {
  const ColorsListview({super.key});

  @override
  State<ColorsListview> createState() => _ColorsListviewState();
}

class _ColorsListviewState extends State<ColorsListview> {
  int? selectedIndex; // Track the selected color index

  @override
  Widget build(BuildContext context) {
    final List<Color> colors =
        List.generate(20, (index) => Colors.primaries[index % Colors.primaries.length]);

    return SizedBox(
      height: 2 * 35, // Adjust height to accommodate larger selected item
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: colors.length,
        itemBuilder: (BuildContext context, int index) {
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = index; // Update the selected index
              });
              BlocProvider.of<AddNoteCubit>(context).updateColor(colors[index]);
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: ColorItem(
                color: colors[index],
                isSelected: index == selectedIndex,
              ),
            ),
          );
        },
      ),
    );
  }
}