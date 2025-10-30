import 'package:flutter/material.dart';
import 'package:register_user/user/tools.dart';

class DateForm extends StatefulWidget {
  final String labelText;
  final DateTime fistDate;
  final DateTime lastDate;
  final Function(DateTime value) onChange;

  const DateForm({
    super.key,
    required this.labelText,
    required this.fistDate,
    required this.lastDate,
    required this.onChange,
  });

  @override
  State<StatefulWidget> createState() => _DateForm();
}

class _DateForm extends State<DateForm> {
  DateTime? date;
  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    decoration: BoxDecoration(
      color: Theme.of(context).primaryColor.withAlpha(80),
      borderRadius: BorderRadius.circular(10),
    ),
    width: double.infinity,
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        Expanded(
          child: Text(
            '${widget.labelText} ${date != null ? dateToSting(date!) : ''}',
            style: TextStyle(
              color: Theme.of(context).primaryColor,
              fontSize: 20,
            ),
          ),
        ),
        GestureDetector(
          child: Icon(
            Icons.calendar_today_outlined,
            color: Theme.of(context).primaryColor,
            size: 30,
          ),
          onTap: () async {
            DateTime? pickedDate = await showDatePicker(
              context: context,
              firstDate: widget.fistDate,
              lastDate: widget.lastDate,
            );
            widget.onChange(pickedDate!);
            setState(() => date = pickedDate);
          },
        ),
      ],
    ),
  );
}
