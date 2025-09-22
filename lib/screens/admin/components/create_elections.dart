import 'package:flutter/material.dart';
import 'package:janus/core/utils/snackbar.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';

class CreateElections extends StatefulWidget {
  final Color primaryColor;
  final Color accentColor;
  final bool isDarkMode;  

  const CreateElections({
    super.key,
    required this.primaryColor,
    required this.accentColor,
    required this.isDarkMode,
  });

  @override
  State<CreateElections> createState() => _CreateElectionsState();
}

class Candidate {
  String name;
  String description;
  String party;

  Candidate({required this.name, required this.party, this.description = ''});
}

class _CreateElectionsState extends State<CreateElections> {
  final _formKey = GlobalKey<FormState>();
  final _candidateFormKey = GlobalKey<FormState>();

  String _title = '';
  // ignore: unused_field
  String _description = '';
  DateTime? _startDate;
  TimeOfDay? _startTime;
  DateTime? _endDate;
  TimeOfDay? _endTime;

  final TextEditingController _electionTitleController = TextEditingController();
  final TextEditingController _electionDescController = TextEditingController();
  final TextEditingController _candidateNameController = TextEditingController();
  final TextEditingController _candidateMfstController = TextEditingController();
  final TextEditingController _politicalPartyController= TextEditingController();

  final List<Candidate> _candidates = [];

  Future<void> showCustomDatePicker({
  required BuildContext context,
  required Function(DateTime) onDateSelected,
}) async {
  DateTime selectedDate = DateTime.now();
  DateTime displayedMonth = DateTime(selectedDate.year, selectedDate.month);

  await showDialog(
    context: context,
    barrierDismissible: true,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          List<Widget> buildWeekDays() {
            const weekdays = ['Su' ,'Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa'];
            return weekdays
                .map((day) => Center(
                      child: Text(
                        day,
                        style: TextStyle(fontWeight: FontWeight.w500, color: Colors.grey[600]),
                      ),
                    ))
                .toList();
          }

          List<Widget> buildDateGrid() {
            final firstDayOfMonth = DateTime(displayedMonth.year, displayedMonth.month, 1);
            final startWeekday = firstDayOfMonth.weekday % 7; // Convert to 0 (Mon) - 6 (Sun)
            final daysInMonth = DateUtils.getDaysInMonth(displayedMonth.year, displayedMonth.month);
            final totalCells = startWeekday + daysInMonth;

            return List.generate(totalCells, (index) {
              if (index < startWeekday) {
                return Container(); // empty cell
              }

              final day = index - startWeekday + 1;
              final currentDate = DateTime(displayedMonth.year, displayedMonth.month, day);
              final isSelected = currentDate.day == selectedDate.day &&
                  currentDate.month == selectedDate.month &&
                  currentDate.year == selectedDate.year;

              return Material(
                child: InkWell(
                  onTap: () => setState(() => selectedDate = currentDate),
                  borderRadius: BorderRadius.circular(5),
                  child: Container(
                    margin: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: isSelected ? Color(0xff2c3d3f) : null,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      "$day",
                      style: TextStyle(
                        color: isSelected ? Colors.white : Colors.black87,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              );
            });
          }

          void changeMonth(int offset) {
            setState(() {
              displayedMonth = DateTime(displayedMonth.year, displayedMonth.month + offset);
            });
          }

          return Center(
            child: Container(
              width: 360,
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 20,
                    offset: Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  /// Header with month/year and navigation
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.keyboard_double_arrow_left, size: 23),
                        onPressed: () => changeMonth(-12),
                      ),
                      IconButton(
                        icon: const Icon(Icons.keyboard_arrow_left, size: 23),
                        onPressed: () => changeMonth(-1),
                      ),
                      Text(
                        "${_monthName(displayedMonth.month)} ${displayedMonth.year}",
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                      ),
                      IconButton(
                        icon: const Icon(Icons.keyboard_arrow_right, size: 23),
                        onPressed: () => changeMonth(1),
                      ),
                      IconButton(
                        icon: const Icon(Icons.keyboard_double_arrow_right, size: 23),
                        onPressed: () => changeMonth(12),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  /// Weekday headers
                  GridView.count(
                    shrinkWrap: true,
                    crossAxisCount: 7,
                    physics: const NeverScrollableScrollPhysics(),
                    children: buildWeekDays(),
                  ),

                  const SizedBox(height: 8),

                  /// Dates
                  GridView.count(
                    shrinkWrap: true,
                    crossAxisCount: 7,
                    physics: const NeverScrollableScrollPhysics(),
                    children: buildDateGrid(),
                  ),

                  const SizedBox(height: 16),

                  /// Action Buttons
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context),
                          style: OutlinedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(5),
                              side: BorderSide(
                                color: Colors.transparent,
                                width: .5
                              )
                            ),
                            backgroundColor: Color(0xff2c3d3f),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          child: const Text("Cancel", style: TextStyle(
                            fontSize: 17
                          )),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            onDateSelected(selectedDate);
                            Navigator.pop(context);
                          },
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(5),
                              side: BorderSide(color: Colors.transparent, width: .5)
                            ),
                            backgroundColor: Color(0xffb2f35f),
                            foregroundColor: Colors.black,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          child: const Text("Apply", style: TextStyle(
                            fontSize: 17
                          )),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

String _monthName(int month) {
  const months = [
    'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December'
  ];
  return months[month - 1];
}

  Future<void> _pickTime({required bool isStart}) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() {
        if (isStart) {
          _startTime = picked;
        } else {
          _endTime = picked;
        }
      });
    }
  }

  void _addCandidate() {
    if (_candidateFormKey.currentState!.validate() && _formKey.currentState!.validate()) {
      setState(() {
        _candidates.add(Candidate(
          name: _candidateNameController.text.trim(),
          description: _candidateMfstController.text.trim(),
          party: _politicalPartyController.text.trim()
        ));
        _candidateNameController.clear();
        _candidateMfstController.clear();
        _politicalPartyController.clear();
      });
    }
  }

  void _removeCandidate(int index) {
    setState(() {
      _candidates.removeAt(index);
    });
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      if (_startDate == null || _startTime == null || _endDate == null || _endTime == null) {
        CustomSnackBar.showSnackBar(
          context, 
          SnackStatus.warning, 
          'Set the date and time'
        );
        return;
      }

      if (_candidates.isEmpty) {
        CustomSnackBar.showSnackBar(
          context, 
          SnackStatus.warning, 
          'Please add at least one candidate'
        );
        return;
      }
      _formKey.currentState!.save();

      final startDateTime = DateTime(
          _startDate!.year, _startDate!.month, _startDate!.day, _startTime!.hour, _startTime!.minute);
      final endDateTime = DateTime(
          _endDate!.year, _endDate!.month, _endDate!.day, _endTime!.hour, _endTime!.minute);

      if (startDateTime.isAfter(endDateTime)) {
        CustomSnackBar.showSnackBar(
          context, 
          SnackStatus.warning, 
          'Start date/time must be before end date/time'
        );
        return;
      }

      // TODO: Connect with backend (Firebase + Ethereum)
      // Send _title, _description, startDateTime, endDateTime, and _candidates list

      CustomSnackBar.showSnackBar(
        context, 
        SnackStatus.success, 
        'Election "$_title" created with ${_candidates.length} candidates!'
      );

      _formKey.currentState!.reset();
      setState(() {
        _startDate = null;
        _startTime = null;
        _endDate = null;
        _endTime = null;
        _candidates.clear();
      });
    }
  }

  final Map<int, String> weekMap = {
  1: "Sunday",
  2: "Monday",
  3: "Tuesday",
  4: "Wednesday",
  5: "Thursday",
  6: "Friday",
  7: "Saturday",
};

String modifiedDate(DateTime time, {bool dateWithTime = true}) {
  // Shift weekday: Sunday = 1, Monday = 2, ..., Saturday = 7
  int shiftedWeekday = time.weekday % 7 + 1;
  String? weekDay = weekMap[shiftedWeekday];

  String day = time.day.toString().padLeft(2, "0");
  String month = time.month.toString().padLeft(2, "0");
  int year = time.year;

  String hour = (time.hour % 12 == 0 ? 12 : time.hour % 12).toString().padLeft(2, "0");
  String minute = time.minute.toString().padLeft(2, "0");
  String meridian = time.hour < 12 ? "AM" : "PM";

  if (!dateWithTime) {
    return "$weekDay, $day/$month/$year";
  }

  return "$weekDay, $day/$month/$year ($hour:$minute $meridian)";
}

  Widget _buildDateTimePicker({
    required String label,
    required DateTime? date,
    required TimeOfDay? time,
    required VoidCallback onDateTap,
    required VoidCallback onTimeTap,
  }) {
    final primaryColor = widget.primaryColor;

    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 18,
                color: primaryColor,
              )),
          const SizedBox(height: 10),

          Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: onDateTap,
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
                    decoration: BoxDecoration(
                      border: Border.all(color: primaryColor.withOpacity(0.3)),
                      borderRadius: BorderRadius.circular(5),
                      color: Colors.grey[200],
                    ),
                    child: Row(
                      children: [
                        Icon(Symbols.calendar_month, size: 20),
                        const SizedBox(width: 13),

                        Text(
                          date == null ? 'Select Date' : modifiedDate(date, dateWithTime: false),
                          style: TextStyle(
                            fontSize: 18,
                            color: date == null
                                ? primaryColor
                                : (widget.isDarkMode ? Colors.white : Colors.black87),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: onTimeTap,
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
                    decoration: BoxDecoration(
                      border: Border.all(color: primaryColor.withOpacity(0.3)),
                      borderRadius: BorderRadius.circular(5),
                      color: Colors.grey[200],
                      
                    ),
                    
                    child: Row(
                      children: [
                        Icon(Symbols.schedule, size: 20),
                        const SizedBox(width: 13),

                        Text(
                          time == null ? 'Select Time' : time.format(context),
                          style: TextStyle(
                            fontSize: 18,
                            color: time == null
                                ? primaryColor
                                : (widget.isDarkMode ? Colors.white : Colors.black87),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCandidateInput() {
    final primaryColor = widget.primaryColor;
    return Form(
      key: _candidateFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Add Candidate',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 18,
              color: primaryColor,
            ),
          ),
          const SizedBox(height: 10),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  children: [
                    TextFormField(
                      style: TextStyle(fontSize: 18, height: 1.2),
                      controller: _candidateNameController,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.grey[200],
                        errorStyle: TextStyle(fontSize: 17),
                        prefixIcon: Icon(Symbols.id_card, size: 20, color: primaryColor),
                        suffixIcon: Icon(
                          _candidateNameController.text.isNotEmpty ? Symbols.cancel : null, 
                          size: 18, 
                          color: primaryColor
                        ),
                        labelText: 'Candidate Name',
                        labelStyle: TextStyle(color: primaryColor, fontSize: 18),
                        floatingLabelStyle: TextStyle(fontSize: 22, color: primaryColor),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: primaryColor, width: .3),
                          borderRadius: BorderRadius.circular(5)
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: primaryColor, width: .5),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: primaryColor, width: .5),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: primaryColor, width: .5),
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      validator: (value) => (value == null || value.trim().isEmpty)
                          ? 'Please enter a candidate name'
                          : null,
                    ),
                    const SizedBox(height: 15),
                
                    TextFormField(
                      style: TextStyle(fontSize: 18, height: 1.2),
                      controller: _politicalPartyController,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.grey[200],
                        errorStyle: TextStyle(fontSize: 17),
                        prefixIcon: Icon(Symbols.groups, size: 20, color: primaryColor),
                        suffixIcon: Icon(
                          _politicalPartyController.text.isNotEmpty ? Symbols.cancel : null, 
                          size: 18, 
                          color: primaryColor
                        ),
                        labelText: 'Political Party',
                        labelStyle:
                            TextStyle(color: primaryColor, fontSize: 18),
                        floatingLabelStyle:
                            TextStyle(fontSize: 22, color: primaryColor),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: primaryColor, width: .3),
                          borderRadius: BorderRadius.circular(5)
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: primaryColor, width: .5),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: primaryColor, width: .5),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: primaryColor, width: .5),
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      validator: (value) =>
                          (value == null || value.trim().isEmpty)
                              ? 'Please enter a political party'
                              : null,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 20),

              Expanded(
                child: TextFormField(
                  style: TextStyle(fontSize: 18, height: 1.2),
                  controller: _candidateMfstController,
                  maxLines: 4,
                  decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.grey[200],
                      prefixIcon: Icon(Symbols.docs, size: 20),
                      suffixIcon: Icon(
                        _candidateMfstController.text.isNotEmpty ? Symbols.cancel : null, 
                        size: 18, 
                        color: primaryColor
                      ),
                      labelText: 'Candidate Manifesto (optional)',
                      labelStyle: TextStyle(color: primaryColor, fontSize: 18),
                      floatingLabelStyle:
                          TextStyle(fontSize: 22, color: primaryColor),
                      enabledBorder: OutlineInputBorder(
                          borderSide:
                              BorderSide(color: primaryColor, width: .3),
                          borderRadius: BorderRadius.circular(5)),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: primaryColor, width: .5),
                        borderRadius: BorderRadius.circular(5),
                      )),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          Align(
            alignment: Alignment.centerRight,
            child: ElevatedButton.icon(
              icon: const Icon(Symbols.person_add, color: Color(0xffb2f35f), size: 25),
              label: const Text('Add Candidate', style: TextStyle(
                fontSize: 20, color: Colors.white
              )),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                backgroundColor: Color(0xff2c3d3f),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
              ),
              onPressed: _addCandidate,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCandidateList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 10),
        Text(
          'Candidates (${_candidates.length})',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: widget.isDarkMode ? Colors.white : Colors.black87,
          ),
        ),
        const SizedBox(height: 10),

        if (_candidates.isEmpty)
          Text(
            '*No candidates added yet*',
            style: TextStyle(
              fontStyle: FontStyle.italic,
              fontSize: 16,
              color: widget.isDarkMode ? Colors.white54 : Colors.black54,
            ),
          )
        else
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _candidates.length,
            separatorBuilder: (_, __) => Divider(color: Colors.grey[400], indent: 10, endIndent: 10),
            itemBuilder: (context, index) {
              final candidate = _candidates[index];
              return ListTile(
                title: Text("${candidate.name} (${candidate.party})",
                    style: TextStyle(
                      fontSize: 18,
                      color: widget.isDarkMode ? Colors.white : Colors.black87,
                      fontWeight: FontWeight.w600,
                    )),
                subtitle: candidate.description.isNotEmpty
                    ? Text(candidate.description,
                        style: TextStyle(
                          fontSize: 16,
                          color: widget.isDarkMode ? Colors.white60 : Colors.black54,
                        ))
                    : null,
                trailing: IconButton(
                  icon: Icon(Icons.delete, color: widget.accentColor),
                  onPressed: () => _removeCandidate(index),
                ),
              );
            },
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = widget.primaryColor;

    return Scaffold(
      backgroundColor: Color(0xffFEFEFA),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                '*Election Details',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 22,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 10),

              // Election title & description
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _electionTitleController,
                      style: TextStyle(fontSize: 18, color: Colors.black),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.grey[200],
                        errorStyle: TextStyle(fontSize: 17),
                        prefixIcon: Icon(Symbols.tag, size: 20, color: Colors.black),
                        suffixIcon: Icon(
                          _electionTitleController.text.isNotEmpty ? Symbols.cancel : null, 
                          size: 18, 
                          color: Colors.black
                        ),
                        labelText: 'Election Title',
                        labelStyle: TextStyle(color: Colors.black, fontSize: 18),
                        helper: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Symbols.info, size: 18),
                            const SizedBox(width: 3),
                            Expanded(
                              child: Text(
                                "Titles like 'Governor of Lagos state, 2027' are recommended for clarity.", 
                                style: TextStyle(
                                fontSize: 14, overflow: TextOverflow.clip
                              )),
                            )
                          ],
                        ),
                        floatingLabelStyle: TextStyle(fontSize: 22, color: primaryColor),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: primaryColor, width: .3),
                          borderRadius: BorderRadius.circular(5)
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: primaryColor, width: .5),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: primaryColor, width: .5),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: primaryColor, width: .5),
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      validator: (value) =>
                          value == null || value.trim().isEmpty ? 'Please enter a title' : null,
                      onSaved: (value) => _title = value!.trim(),
                    ),
                  ),
                  const SizedBox(width: 20),

                  Expanded(
                    child: TextFormField(
                      style: TextStyle(fontSize: 18),
                      maxLines: 3,
                      minLines: 1,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.grey[200],
                        prefixIcon: Icon(Symbols.tooltip_2, size: 20),
                        suffixIcon: Icon(
                          _electionDescController.text.isNotEmpty ? Symbols.cancel : null, 
                          size: 18
                        ),
                        labelText: 'Election Description (optional)',
                        labelStyle: TextStyle(color: primaryColor, fontSize: 18),
                        floatingLabelStyle:
                            TextStyle(fontSize: 22, color: primaryColor),
                        enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: primaryColor, width: .3),
                            borderRadius: BorderRadius.circular(5)),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: primaryColor, width: .5),
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      onSaved: (value) => _description = value?.trim() ?? '',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Start Date & Time
              Row(
  children: [
    _buildDateTimePicker(
      label: 'Start Date & Time',
      date: _startDate,
      time: _startTime,
      onDateTap: () {
        showCustomDatePicker(
          context: context,
          onDateSelected: (pickedDate) {
            setState(() {
              _startDate = pickedDate;
            });
          },
        );
      },
      onTimeTap: () => _pickTime(isStart: true),
    ),
    const SizedBox(width: 20),
    
    _buildDateTimePicker(
      label: 'End Date & Time',
      date: _endDate,
      time: _endTime,
      onDateTap: () {
        showCustomDatePicker(
          context: context,
          onDateSelected: (pickedDate) {
            setState(() {
              _endDate = pickedDate;
            });
          },
        );
      },
      onTimeTap: () => _pickTime(isStart: false),
    ),
  ],
),

              const SizedBox(height: 32),

              // Candidate Input Form
              _buildCandidateInput(),

              // Candidate List
              _buildCandidateList(),

              const SizedBox(height: 32),

              // Submit Button
              ElevatedButton.icon(
                icon: const Icon(Symbols.add_circle, color: Color(0xffb2f35f), size: 25),
                label: const Text('Create Election', style: TextStyle(fontSize: 20, color: Colors.white)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xff2c3d3f),
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                ),
                onPressed: _submitForm,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
