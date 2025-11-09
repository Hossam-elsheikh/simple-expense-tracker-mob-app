import 'dart:io'; // platform check
import 'package:expense_tracker/models/expense.dart';
import 'package:flutter/cupertino.dart'; // ios styles
import 'package:flutter/material.dart';

class NewExpense extends StatefulWidget {
  const NewExpense({super.key, required this.onAddExpense});
  final Function(Expense expense) onAddExpense;
  @override
  State<NewExpense> createState() {
    return _NewExpenseState();
  }
}

class _NewExpenseState extends State<NewExpense> {
  final _titleController =
      TextEditingController(); // you should dispose controllers when not needed

  final _amountController = TextEditingController();
  DateTime? _selectedDate;
  String? _selectedCategory = Category.entertainment.name;

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  void _presentDatePicker() async {
    final now = DateTime.now();
    final firstDate = DateTime(now.year - 1, now.month, now.day);
    final lastDate = DateTime(now.year + 1, now.month, now.day);
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: firstDate,
      lastDate: lastDate,
    );
    setState(() {
      _selectedDate = pickedDate;
    });
  }

  void _showDialog() {
    if (Platform.isIOS) {
      showCupertinoDialog(
        context: context,
        builder: (ctx) => CupertinoAlertDialog(
          title: const Text('Invalid Input'),
          content: const Text(
            'Please make sure to enter a valid title, amount, date.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(ctx).pop();
              },
              child: const Text('Okay'),
            ),
          ],
        ),
      );
    } else {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Invalid Input'),
          content: const Text(
            'Please make sure to enter a valid title, amount, date.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(ctx).pop();
              },
              child: const Text('Okay'),
            ),
          ],
        ),
      );
    }
  }

  void _submitData() {
    final enteredAmount = double.tryParse(_amountController.text);
    if (_titleController.text.trim().isEmpty ||
        enteredAmount == null ||
        enteredAmount <= 0 ||
        _selectedDate == null) {
      // to show cupertino style dialog in iOS, use showCupertinoDialog

      // Show error dialog
      _showDialog();
      return;
    }
    setState(() {
      Expense newExpense = Expense(
        title: _titleController.text,
        amount: enteredAmount,
        date: _selectedDate!,
        category: Category.values.firstWhere(
          (cat) => cat.name == _selectedCategory,
        ),
      );
      widget.onAddExpense(newExpense);
      Navigator.pop(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    final keyboardSpace = MediaQuery.of(
      context,
    ).viewInsets.bottom; // get keyboard space
    Widget textField = Expanded(
      child: TextField(
        controller: _titleController,
        maxLength: 50,
        decoration: const InputDecoration(labelText: 'Title'),
      ),
    );
    Widget amountField = Expanded(
      child: TextField(
        controller: _amountController,
        keyboardType: TextInputType.number,
        decoration: const InputDecoration(
          prefixText: '\$',
          labelText: 'Amount',
        ),
      ),
    );
    Widget categoryDropdown = Expanded(
      child: DropdownButton(
        value: _selectedCategory,
        items: Category.values
            .map(
              (category) => DropdownMenuItem(
                value: category.name,
                child: Text(
                  category.name.toUpperCase(),
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.normal),
                ),
              ),
            )
            .toList(),
        onChanged: (value) {
          setState(() {
            _selectedCategory = value;
          });
        },
      ),
    );
    Widget datePicker = Expanded(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            _selectedDate == null
                ? 'Select Date'
                : formatter.format(_selectedDate!),
          ),
          IconButton(
            onPressed: _presentDatePicker,
            icon: Icon(Icons.calendar_month),
          ),
        ],
      ),
    );
    // wrapping with LayoutBuilder to get constraints for responsive design
    return LayoutBuilder(
      builder: (ctx, constraints) {
        final width = constraints.maxWidth;
        return SizedBox(
          height: double.infinity,
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.fromLTRB(16, 16, 16, keyboardSpace + 16),
              child: Column(
                spacing: 10,
                children: [
                  if (width >= 600)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 10,
                      children: [textField, amountField],
                    )
                  else
                    Row(children: [textField]),
                  if (width >= 600)
                    Row(spacing: 10, children: [categoryDropdown, datePicker])
                  else
                    Column(
                      spacing: 10,
                      children: [
                        Row(spacing: 10, children: [amountField, datePicker]),
                        Row(children: [categoryDropdown]),
                      ],
                    ),
                  Row(
                    spacing: 10,
                    children: [
                      const Spacer(),
                      ElevatedButton(
                        onPressed: _submitData,
                        child: Text('Save Expense'),
                        // style: ElevatedButton.styleFrom(padding: EdgeInsets.all(10)),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text(
                          'Cancel',
                          style: TextStyle(
                            color: const Color.fromARGB(255, 155, 70, 70),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
