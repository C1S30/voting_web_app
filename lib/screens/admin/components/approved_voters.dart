import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ApprovedVotersPage extends StatefulWidget {
  final Color primaryColor;
  final Color accentColor;
  final bool isDarkMode;

  const ApprovedVotersPage({
    super.key,
    required this.primaryColor,
    required this.accentColor,
    required this.isDarkMode,
  });

  @override
  State<ApprovedVotersPage> createState() => _ApprovedVotersPageState();
}

class _ApprovedVotersPageState extends State<ApprovedVotersPage> {
  // final Map<int, String> weekMap = {
  //   1: "Sunday",
  //   2: "Monday",
  //   3: "Tuesday",
  //   4: "Wednesday",
  //   5: "Thursday",
  //   6: "Friday",
  //   7: "Saturday"
  // };

  String modifiedDate(DateTime time) {
    var day = (time.day).toString().padLeft(2, "0");
    var month = (time.month).toString().padLeft(2, "0");
    var year = time.year;
    var hour = (time.hour % 12).toString().padLeft(2, "0");
    var minute = time.minute.toString().padLeft(2, '0');
    var meridian = time.hour < 12 ? "AM" : "PM";
    return "$day/$month/$year ($hour:$minute $meridian)";
  }

  final List<Map<String, dynamic>> allVoters = [
    {
      'address': '0x7c5ea4b7b353A59b3dB5d0111D9e8ddEDDB16bBB',
      'approvalTimestamp': DateTime.now().subtract(Duration(seconds: 300)),
      'nin': '12345678901',
      'status': 'pending'
    },
    {
      'address': '0x14d18F016A64d79B43375567F7a06D33EE99a0c3',
      'approvalTimestamp': DateTime.now().subtract(Duration(hours: 16)),
      'nin': '45678901234',
      'status': 'verified'
    },
    {
      'address': '0x36A35F2513c6C096DE2Ba337196614D73a11eaA4',
      'approvalTimestamp': DateTime.now().subtract(Duration(days: 100)),
      'nin': '',
      'status': 'pending'
    },
    {
      'address': '0x36A35F2513c6C096DE2Ba337196614D73a11eaA4',
      'approvalTimestamp': DateTime.now().subtract(Duration(days: 100)),
      'nin': '78901234567',
      'status': 'verified'
    },
  ];

  List<Map<String, dynamic>> filteredVoters = [];
  int _rowsPerPage = 5;
  final List<int> _availableRowsPerPage = [5, 10, 15, 20];

  String searchQuery = '';
  String? statusFilter;
  DateTimeRange? dateRangeFilter;
  late _VoterDataSource dataSource;

  @override
  void initState() {
    super.initState();
    filteredVoters = List.from(allVoters);
    dataSource = _VoterDataSource(
      data: filteredVoters,
      formatTimestamp: modifiedDate,
      textColor: widget.isDarkMode ? Colors.white : Colors.black87,
      onDelete: (index) {
        setState(() {
          filteredVoters.removeAt(index);
          allVoters.removeAt(index);
        });
      },
      onEdit: (index) {
        final voter = filteredVoters[index];
        final ninController = TextEditingController(text: voter['nin']);

        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Edit NIN'),
            content: TextField(
              controller: ninController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                  labelText: 'National Identification Number'),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    filteredVoters[index]['nin'] = ninController.text.trim();
                  });
                  Navigator.pop(context);
                },
                child: const Text('Save'),
              ),
            ],
          ),
        );
      },
    );

  }

  void filterVoters() {
    filteredVoters = allVoters.where((voter) {
      if (statusFilter != null && statusFilter != voter['status']) {
        return false;
      }

      if (searchQuery.isNotEmpty && !voter['address'].toString().contains(searchQuery.toLowerCase())) {
        return false;
      }

      return true;
    }).toList();

    dataSource = _VoterDataSource(data: filteredVoters, formatTimestamp: modifiedDate);
    setState(() {});
  }

  void clearFilters() {
    setState(() {
      searchQuery = '';
      statusFilter = null;
      dateRangeFilter = null;
      filteredVoters = List.from(allVoters);
      dataSource = _VoterDataSource(data: filteredVoters, formatTimestamp: modifiedDate);
    });
  }

  void pickDateRange() async {
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      initialDateRange: dateRangeFilter,
    );
    if (picked != null) {
      dateRangeFilter = picked;
      filterVoters();
    }
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = widget.isDarkMode ? Colors.black : Colors.white;
    

    // return Scaffold(
    //   backgroundColor: bgColor,
    //   body: Padding(
    //     padding: const EdgeInsets.all(16),
    //     child: Column(
    //       children: [
    //         // Filter Search Bar
    //         TextField(
    //           onChanged: _applyFilter,
    //           style: TextStyle(color: textColor),
    //           decoration: InputDecoration(
    //             hintText: 'Filter by Wallet Address or NIN',
    //             hintStyle: TextStyle(color: textColor.withOpacity(0.5)),
    //             prefixIcon: Icon(Icons.search, color: textColor),
    //             border: OutlineInputBorder(
    //               borderRadius: BorderRadius.circular(8),
    //               borderSide: BorderSide(color: widget.primaryColor),
    //             ),
    //             focusedBorder: OutlineInputBorder(
    //               borderSide: BorderSide(color: widget.accentColor),
    //             ),
    //           ),
    //         ),
    //         const SizedBox(height: 16),
    //         Expanded(
    //           child: SingleChildScrollView(
    //             child: DataTableTheme(
    //               data: DataTableThemeData(
    //                 headingRowColor: WidgetStateProperty.all(
    //                     widget.primaryColor.withOpacity(0.1)),
    //                 headingTextStyle: TextStyle(
    //                   fontWeight: FontWeight.bold,
    //                   color: widget.primaryColor,
    //                   fontSize: 14,
    //                 ),
    //                 dataRowColor: WidgetStateProperty.resolveWith(
    //                     (states) => Colors.grey.shade100),
    //                 dividerThickness: 0.6,
    //               ),
    //               child: PaginatedDataTable(
    //                 header: Text(
    //                   'Approved Voters',
    //                   style: TextStyle(
    //                     fontSize: 22,
    //                     fontWeight: FontWeight.bold,
    //                     color: widget.primaryColor,
    //                   ),
    //                 ),
    //                 columns: [
    //                   DataColumn(
    //                     label: Text(
    //                       'Wallet Address',
    //                       style: TextStyle(
    //                         fontWeight: FontWeight.bold,
    //                         color: textColor,
    //                       ),
    //                     ),
    //                   ),
    //                   DataColumn(
    //                     label: Text(
    //                       'NIN',
    //                       style: TextStyle(
    //                         fontWeight: FontWeight.bold,
    //                         color: textColor,
    //                       ),
    //                     ),
    //                   ),
    //                   DataColumn(
    //                     label: Text(
    //                       'Approval Time',
    //                       style: TextStyle(
    //                         fontWeight: FontWeight.bold,
    //                         color: textColor,
    //                       ),
    //                     ),
    //                   ),
    //                 ],
    //                 source: _VoterDataSource(
    //                   data: filteredVoters,
    //                   formatTimestamp: modifiedDate,
    //                   textColor: textColor,
    //                 ),
    //                 rowsPerPage: _rowsPerPage,
    //                 availableRowsPerPage: _availableRowsPerPage,
    //                 onRowsPerPageChanged: (value) {
    //                   if (value != null) {
    //                     setState(() => _rowsPerPage = value);
    //                   }
    //                 },
    //                 showCheckboxColumn: false,
    //                 dividerThickness: 0.4,
                    
    //               ),
    //             ),
    //           ),
    //         ),
    //       ],
    //     ),
    //   ),
    // );

    return Scaffold(
      backgroundColor: bgColor,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              style: const TextStyle(fontSize: 16),
              decoration: InputDecoration(
                labelText: 'Search by NIN or Wallet Address',
                floatingLabelStyle: TextStyle(color: widget.primaryColor, fontSize: 20),
                prefixIcon: const Icon(Icons.search, size: 20),
                border: const OutlineInputBorder(),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: widget.primaryColor, width: .3),
                  borderRadius: BorderRadius.circular(5)),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: widget.primaryColor, width: .5),
                  borderRadius: BorderRadius.circular(5),
                ),
                errorBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: widget.primaryColor, width: .5),
                  borderRadius: BorderRadius.circular(5),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: widget.primaryColor, width: .5),
                  borderRadius: BorderRadius.circular(5),
                ),
                suffixIcon: searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          searchQuery = '';
                          clearFilters();
                        },
                      )
                    : null,
              ),
              onChanged: (value) {
                searchQuery = value;

                filterVoters();
              },
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: statusFilter,
                    decoration: InputDecoration(
                      labelText: 'Filter by verification status',
                      floatingLabelStyle: TextStyle(color: widget.primaryColor, fontSize: 20),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: widget.primaryColor, width: .3),
                        borderRadius: BorderRadius.circular(5)),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: widget.primaryColor, width: .3),
                        borderRadius: BorderRadius.circular(5)),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: widget.primaryColor, width: .5),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: widget.primaryColor, width: .5),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      focusedErrorBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: widget.primaryColor, width: .5),
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    items: const [
                      DropdownMenuItem(value: null, child: Text('All')),
                      DropdownMenuItem(value: 'verified', child: Text('Verified')),
                      DropdownMenuItem(value: 'pending', child: Text('Pending')),
                    ],
                    onChanged: (val) {
                      statusFilter = val;

                      filterVoters();
                    },
                  ),
                ),
                const SizedBox(width: 12),

                ElevatedButton.icon(
                  onPressed: pickDateRange,
                  icon: const Icon(Icons.date_range, color: Colors.black, size: 20),
                  style: ButtonStyle(
                    padding: WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 15, vertical: 19)),
                    backgroundColor: WidgetStatePropertyAll(Color(0xffb2f35f)),
                    shape: WidgetStatePropertyAll(RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(5)
                    ))
                  ),
                  label: Text(
                    style: TextStyle(color: Colors.black, fontSize: 16),
                    dateRangeFilter == null
                        ? 'Select Date Range'
                        : '${DateFormat('MM/dd/yyyy').format(dateRangeFilter!.start)} - ${DateFormat('MM/dd/yyyy').format(dateRangeFilter!.end)}',
                  ),
                ),
                const SizedBox(width: 5),

                IconButton(
                  onPressed: clearFilters,
                  icon: const Icon(Icons.clear),
                  tooltip: 'Clear Filters',
                ),
              ],
            ),
            const SizedBox(height: 10),
            
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    child: Container(
                      width: constraints.maxWidth,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: DataTableTheme(
                        data: DataTableThemeData(
                          headingRowColor: WidgetStateProperty.all(widget.primaryColor.withOpacity(0.1)),
                          headingTextStyle: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: widget.primaryColor,
                            fontSize: 14,
                          ),
                          dataRowColor: WidgetStateProperty.resolveWith((states) => Colors.grey.shade100),
                          dividerThickness: 0.6,
                        ),
                        child: PaginatedDataTable(
                          header: Text("Yello!"),
                            columns: const [
                            DataColumn(label: Text('S/N')),
                            DataColumn(label: Text('Wallet Address')),
                            DataColumn(label: Text('NIN')),
                            DataColumn(label: Text('Timestamp')),
                            DataColumn(label: Text('Status')),
                            DataColumn(label: Text('Actions')),
                          ],
                          source: dataSource,
                          rowsPerPage: _rowsPerPage,
                          availableRowsPerPage: _availableRowsPerPage,
                          onRowsPerPageChanged: (value) {
                            setState(() {
                              _rowsPerPage = value!;
                            });
                          },
                          columnSpacing: 24,
                          showFirstLastButtons: true,
                          dividerThickness: 0.6,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _VoterDataSource extends DataTableSource {
  final List<Map<String, dynamic>> data;
  final String Function(DateTime) formatTimestamp;
  final Color? textColor;
  final void Function(int index)? onDelete;
  final void Function(int index)? onEdit;

  _VoterDataSource({
    required this.data,
    required this.formatTimestamp,
    this.textColor = Colors.black87,
    this.onDelete,
    this.onEdit,
  });

  @override
  DataRow? getRow(int index) {
    if (index >= data.length) return null;
    final voter = data[index];

    return DataRow.byIndex(
      index: index,
      cells: [
        DataCell(Text("${index + 1}", style: TextStyle(color: textColor))),
        DataCell(Text(voter['address'], style: TextStyle(color: textColor))),
        DataCell(Text(voter['nin'].isEmpty ? "—" : voter['nin'], style: TextStyle(color: textColor))),
        DataCell(Text(
          formatTimestamp(voter['approvalTimestamp']),
          style: TextStyle(color: textColor?.withOpacity(0.8)),
        )),
        DataCell(
          Chip(
            label: Text(
              voter['status'] == 'verified' ? 'Verified' : 'Pending',
              style: const TextStyle(color: Colors.white),
            ),
            backgroundColor: voter['status'] == 'verified' ? Colors.green : Colors.orange,
          ),
        ),
        DataCell(
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.edit, size: 18),
                tooltip: 'Edit',
                onPressed: () => onEdit?.call(index),
              ),
              IconButton(
                icon: const Icon(Icons.delete, size: 18),
                tooltip: 'Delete',
                onPressed: () => onDelete?.call(index),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  bool get isRowCountApproximate => false;

  @override
  int get rowCount => data.length;

  @override
  int get selectedRowCount => 0;
}

