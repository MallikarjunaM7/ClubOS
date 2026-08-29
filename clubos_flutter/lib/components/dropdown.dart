import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DropdownComponent<T> extends StatefulWidget {
  final T? selected;
  final List<T> options;
  final Function(T?) onSelect;
  final Function(T?)? getLabel;
  final String? type;

  const DropdownComponent({
    super.key,
    this.getLabel,
    required this.selected,
    required this.options,
    required this.onSelect,
    required this.type,
  });

  @override
  State<DropdownComponent<T>> createState() => _DropdownComponentState<T>();
}

class _DropdownComponentState<T> extends State<DropdownComponent<T>> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 55,
      width: 350,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black),
        borderRadius: const BorderRadius.all(Radius.circular(6)),
        color: const Color.fromARGB(255, 251, 248, 248),
      ),
      padding: const EdgeInsets.all(12),
      child: Center(
        child: DropdownButtonHideUnderline(
          child: DropdownButton<T>(
            icon: const Icon(
              Icons.arrow_drop_down,
              size: 32,
              color: Colors.black,
            ),
            isExpanded: true,
            value: widget.selected,
            dropdownColor: Theme.of(context).colorScheme.primary,
            borderRadius: const BorderRadius.all(Radius.circular(5)),
            hint: Text(
              "Select ${widget.type}",
              style: GoogleFonts.sairaSemiCondensed(
                fontWeight: FontWeight.w500,
                fontSize: 19,
                color: Colors.black,
              ),
            ),
            items: widget.options.map((T item) {
              final label = widget.getLabel != null
                  ? widget.getLabel!(item)
                  : item.toString();
              return DropdownMenuItem<T>(
                value: item,
                child: Text(
                  label, // directly display string value
                  style: GoogleFonts.signikaNegative(
                    fontWeight: FontWeight.w500,
                    fontSize: 19,
                    color: const Color.fromARGB(255, 62, 62, 62),
                  ),
                ),
              );
            }).toList(),
            onChanged: (T? newValue) {
              widget.onSelect(newValue);
            },
          ),
        ),
      ),
    );
  }
}
