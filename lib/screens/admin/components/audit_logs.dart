import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AuditLogsPage extends StatefulWidget {
  final Color primaryColor;
  final Color accentColor;
  final bool isDarkMode;

  const AuditLogsPage({
    super.key,
    required this.primaryColor,
    required this.accentColor,
    required this.isDarkMode,
  });

  @override
  State<AuditLogsPage> createState() => _AuditLogsPageState();
}

class _AuditLogsPageState extends State<AuditLogsPage> {
  List<Map<String, String>> allLogs = [
    {
      'timestamp': '2025-05-24 14:32:10',
      'user': '0xAbC1234fEf5678...',
      'action': 'Create Election',
      'target': 'Election ID: 101',
      'status': 'Success',
      'txHash': '0xabc123def456...',
    },
    {
      'timestamp': '2025-05-24 15:00:45',
      'user': '0xBcd2345gHi6789...',
      'action': 'Add Candidate',
      'target': 'Candidate ID: 55',
      'status': 'Success',
      'txHash': '0xdef789abc012...',
    },
    {
      'timestamp': '2025-05-24 15:10:30',
      'user': '0xCde3456jKl7890...',
      'action': 'Approve Voter',
      'target': 'Voter ID: 202',
      'status': 'Success',
      'txHash': '0xghi345jkl678...',
    },
    {
      'timestamp': '2025-05-24 15:25:17',
      'user': '0xEfG4567MnO9012...',
      'action': 'Publish Results',
      'target': 'Election ID: 101',
      'status': 'Success',
      'txHash': '0xlmn901opq234...',
    },
    {
      'timestamp': '2025-05-24 15:30:05',
      'user': '0xHij5678OpQ2345...',
      'action': 'Monitor Election',
      'target': 'Election ID: 101',
      'status': 'Success',
      'txHash': '0xpqr567stu890...',
    },
    {
      'timestamp': '2025-05-24 16:00:12',
      'user': '0xKlm6789QrS3456...',
      'action': 'Add Candidate',
      'target': 'Candidate ID: 56',
      'status': 'Failed',
      'txHash': '0xstu123vwx456...',
    },
    {
      'timestamp': '2025-05-24 16:15:33',
      'user': '0xNop7890StU4567...',
      'action': 'Create Election',
      'target': 'Election ID: 102',
      'status': 'Success',
      'txHash': '0xvwx789yz0123...',
    },
    {
      'timestamp': '2025-05-24 16:20:44',
      'user': '0xQrs8901UvW5678...',
      'action': 'Approve Voter',
      'target': 'Voter ID: 203',
      'status': 'Success',
      'txHash': '0xyz345abc678...',
    },
    {
      'timestamp': '2025-05-24 16:45:10',
      'user': '0xTuv9012WxY6789...',
      'action': 'Publish Results',
      'target': 'Election ID: 102',
      'status': 'Pending',
      'txHash': '0xabc890def234...',
    },
    {
      'timestamp': '2025-05-24 17:00:00',
      'user': '0xWxy0123ZaB7890...',
      'action': 'View Audit Logs',
      'target': 'N/A',
      'status': 'Success',
      'txHash': 'N/A',
    },
  ];

  List<Map<String, String>> filteredLogs = [];
  String searchQuery = '';
  String? statusFilter;
  DateTimeRange? dateRangeFilter;

  late AuditLogDataSource dataSource;
  int _rowsPerPage = 5;

  @override
  void initState() {
    super.initState();
    filteredLogs = List.from(allLogs);
    dataSource = AuditLogDataSource(filteredLogs, widget.isDarkMode);
  }

  void filterLogs() {
    filteredLogs = allLogs.where((log) {
      final user = log['user']!.toLowerCase();
      final action = log['action']!.toLowerCase();
      final status = log['status']!.toLowerCase();
      final timestamp =
          DateFormat('yyyy-MM-dd HH:mm:ss').parse(log['timestamp']!);

      if (searchQuery.isNotEmpty) {
        final q = searchQuery.toLowerCase();
        if (!user.contains(q) && !action.contains(q)) return false;
      }

      if (statusFilter != null && status != statusFilter!.toLowerCase()) {
        return false;
      }

      if (dateRangeFilter != null &&
          (timestamp.isBefore(dateRangeFilter!.start) ||
              timestamp.isAfter(dateRangeFilter!.end))) {
        return false;
      }

      return true;
    }).toList();

    dataSource = AuditLogDataSource(filteredLogs, widget.isDarkMode);
    setState(() {});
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
      filterLogs();
    }
  }

  void clearFilters() {
    setState(() {
      searchQuery = '';
      statusFilter = null;
      dateRangeFilter = null;
      filteredLogs = List.from(allLogs);
      dataSource = AuditLogDataSource(filteredLogs, widget.isDarkMode);
    });
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = widget.isDarkMode ? Colors.black : Colors.white;
    // final textColor = widget.isDarkMode ? Colors.white : Colors.black;

    return Scaffold(
      backgroundColor: bgColor,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              style: const TextStyle(fontSize: 16),
              decoration: InputDecoration(
                labelText: 'Search by Action or User',
                floatingLabelStyle: TextStyle(color: widget.primaryColor),
                prefixIcon: const Icon(Icons.search),
                border: const OutlineInputBorder(),
                suffixIcon: searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          searchQuery = '';
                          filterLogs();
                        },
                      )
                    : null,
              ),
              onChanged: (val) {
                searchQuery = val;
                filterLogs();
              },
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: statusFilter,
                    decoration: const InputDecoration(
                      labelText: 'Filter by Status',
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(value: null, child: Text('All')),
                      DropdownMenuItem(
                          value: 'Success', child: Text('Success')),
                      DropdownMenuItem(
                          value: 'Pending', child: Text('Pending')),
                      DropdownMenuItem(value: 'Failed', child: Text('Failed')),
                    ],
                    onChanged: (val) {
                      statusFilter = val;
                      filterLogs();
                    },
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton.icon(
                  onPressed: pickDateRange,
                  style: ButtonStyle(
                      backgroundColor:
                          WidgetStatePropertyAll(Color(0xff2c3d3f)),
                      shape: WidgetStatePropertyAll(RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(5)))),
                  icon: const Icon(Icons.date_range),
                  label: Text(
                    dateRangeFilter == null
                        ? 'Select Date Range'
                        : '${DateFormat('MM/dd/yyyy').format(dateRangeFilter!.start)} - ${DateFormat('MM/dd/yyyy').format(dateRangeFilter!.end)}',
                  ),
                ),
                const SizedBox(width: 12),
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
                          headingRowColor: WidgetStateProperty.all(
                              widget.primaryColor.withOpacity(0.1)),
                          headingTextStyle: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: widget.primaryColor,
                            fontSize: 14,
                          ),
                          dataRowColor: WidgetStateProperty.resolveWith(
                              (states) => Colors.grey.shade100),
                          dividerThickness: 0.6,
                        ),
                        child: PaginatedDataTable(
                          columns: const [
                            DataColumn(label: Text('Timestamp')),
                            DataColumn(label: Text('User')),
                            DataColumn(label: Text('Action')),
                            DataColumn(label: Text('Status')),
                            DataColumn(label: Text('Tx Hash')),
                          ],
                          source: dataSource,
                          rowsPerPage: _rowsPerPage,
                          availableRowsPerPage: [5, 10],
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

class AuditLogDataSource extends DataTableSource {
  final List<Map<String, String>> logs;
  final bool isDarkMode;

  AuditLogDataSource(this.logs, this.isDarkMode);

  @override
  DataRow? getRow(int index) {
    if (index >= logs.length) return null;
    final log = logs[index];
    final date = DateFormat('yyyy-MM-dd HH:mm:ss').parse(log['timestamp']!);
    final dateStr = DateFormat('MMM dd, yyyy (hh:mm a)').format(date);

    Color statusColor(String status) {
      switch (status.toLowerCase()) {
        case 'success':
          return Colors.green;
        case 'failed':
          return Colors.red;
        case 'pending':
          return Colors.orange;
        default:
          return isDarkMode ? Colors.white : Colors.black;
      }
    }

    return DataRow(cells: [
      DataCell(Text(dateStr)),
      DataCell(Tooltip(message: log['user']!, child: Text(log['user']!))),
      DataCell(Text(log['action']!)),
      DataCell(Text(
        log['status']!,
        style: TextStyle(color: statusColor(log['status']!)),
      )),
      DataCell(Tooltip(message: log['txHash']!, child: Text(log['txHash']!))),
    ]);
  }

  @override
  bool get isRowCountApproximate => false;

  @override
  int get rowCount => logs.length;

  @override
  int get selectedRowCount => 0;
}
