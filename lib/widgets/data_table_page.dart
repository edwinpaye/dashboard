import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../models/app_state.dart';

class DataTablePage extends StatefulWidget {
  const DataTablePage({Key? key}) : super(key: key);

  @override
  State<DataTablePage> createState() => _DataTablePageState();
}

class _DataTablePageState extends State<DataTablePage> {
  int _sortColumnIndex = 0;
  bool _sortAscending = true;
  String _filterStatus = 'All';

  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(
      builder: (context, appState, _) {
        final filteredData = _getFilteredData(appState.tableData);
        
        return SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Data Tables',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: () => _showAddDialog(context),
                    icon: const Icon(Icons.add),
                    label: const Text('Add User'),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _buildFilters(context),
              const SizedBox(height: 24),
              _buildDataTable(context, filteredData, appState),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFilters(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Text(
              'Filter by Status:',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(width: 16),
            DropdownButton<String>(
              value: _filterStatus,
              items: ['All', 'Active', 'Inactive', 'Pending']
                  .map((status) => DropdownMenuItem(
                        value: status,
                        child: Text(status),
                      ))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  _filterStatus = value ?? 'All';
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDataTable(BuildContext context, List<TableItem> data, AppState appState) {
    return Card(
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: ConstrainedBox(
          constraints: BoxConstraints(minWidth: MediaQuery.of(context).size.width - 48),
          child: DataTable(
            sortColumnIndex: _sortColumnIndex,
            sortAscending: _sortAscending,
            columns: [
              DataColumn(
                label: const Text('ID'),
                numeric: true,
                onSort: (columnIndex, ascending) => _sort<num>((item) => item.id, columnIndex, ascending),
              ),
              DataColumn(
                label: const Text('Name'),
                onSort: (columnIndex, ascending) => _sort<String>((item) => item.name, columnIndex, ascending),
              ),
              DataColumn(
                label: const Text('Email'),
                onSort: (columnIndex, ascending) => _sort<String>((item) => item.email, columnIndex, ascending),
              ),
              DataColumn(
                label: const Text('Status'),
                onSort: (columnIndex, ascending) => _sort<String>((item) => item.status, columnIndex, ascending),
              ),
              DataColumn(
                label: const Text('Join Date'),
                onSort: (columnIndex, ascending) => _sort<DateTime>((item) => item.joinDate, columnIndex, ascending),
              ),
              DataColumn(
                label: const Text('Revenue'),
                numeric: true,
                onSort: (columnIndex, ascending) => _sort<num>((item) => item.revenue, columnIndex, ascending),
              ),
              const DataColumn(label: Text('Actions')),
            ],
            rows: data.map((item) => DataRow(
              cells: [
                DataCell(Text(item.id.toString())),
                DataCell(Text(item.name)),
                DataCell(Text(item.email)),
                DataCell(_buildStatusChip(item.status)),
                DataCell(Text(DateFormat('MMM dd, yyyy').format(item.joinDate))),
                DataCell(Text('\${item.revenue.toStringAsFixed(2)}')),
                DataCell(
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, size: 20),
                        onPressed: () => _showEditDialog(context, item, appState),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, size: 20),
                        onPressed: () => _confirmDelete(context, item, appState),
                      ),
                    ],
                  ),
                ),
              ],
            )).toList(),
          ),
        ),
      ),
    );
  }

  Widget _buildStatusChip(String status) {
    Color color;
    switch (status) {
      case 'Active':
        color = Colors.green;
        break;
      case 'Inactive':
        color = Colors.red;
        break;
      case 'Pending':
        color = Colors.orange;
        break;
      default:
        color = Colors.grey;
    }

    return Chip(
      label: Text(
        status,
        style: const TextStyle(color: Colors.white, fontSize: 12),
      ),
      backgroundColor: color,
    );
  }

  List<TableItem> _getFilteredData(List<TableItem> data) {
    if (_filterStatus == 'All') return data;
    return data.where((item) => item.status == _filterStatus).toList();
  }

  void _sort<T>(Comparable<T> Function(TableItem item) getField, int columnIndex, bool ascending) {
    setState(() {
      _sortColumnIndex = columnIndex;
      _sortAscending = ascending;
    });
  }

  void _showAddDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => _UserFormDialog(),
    );
  }

  void _showEditDialog(BuildContext context, TableItem item, AppState appState) {
    showDialog(
      context: context,
      builder: (context) => _UserFormDialog(item: item),
    );
  }

  void _confirmDelete(BuildContext context, TableItem item, AppState appState) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm Delete'),
        content: Text('Are you sure you want to delete ${item.name}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final index = appState.tableData.indexOf(item);
              appState.deleteTableItem(index);
              Navigator.pop(context);
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}

class _UserFormDialog extends StatefulWidget {
  final TableItem? item;

  const _UserFormDialog({this.item});

  @override
  State<_UserFormDialog> createState() => _UserFormDialogState();
}

class _UserFormDialogState extends State<_UserFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _revenueController;
  late String _status;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.item?.name ?? '');
    _emailController = TextEditingController(text: widget.item?.email ?? '');
    _revenueController = TextEditingController(text: widget.item?.revenue.toString() ?? '');
    _status = widget.item?.status ?? 'Active';
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.item == null ? 'Add User' : 'Edit User'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Name'),
              validator: (value) => value?.isEmpty == true ? 'Name is required' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _emailController,
              decoration: const InputDecoration(labelText: 'Email'),
              validator: (value) => value?.isEmpty == true ? 'Email is required' : null,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _status,
              decoration: const InputDecoration(labelText: 'Status'),
              items: ['Active', 'Inactive', 'Pending']
                  .map((status) => DropdownMenuItem(
                        value: status,
                        child: Text(status),
                      ))
                  .toList(),
              onChanged: (value) => setState(() => _status = value!),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _revenueController,
              decoration: const InputDecoration(labelText: 'Revenue'),
              keyboardType: TextInputType.number,
              validator: (value) => value?.isEmpty == true ? 'Revenue is required' : null,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              final appState = Provider.of<AppState>(context, listen: false);
              final newItem = TableItem(
                id: widget.item?.id ?? DateTime.now().millisecondsSinceEpoch,
                name: _nameController.text,
                email: _emailController.text,
                status: _status,
                joinDate: widget.item?.joinDate ?? DateTime.now(),
                revenue: double.parse(_revenueController.text),
              );

              if (widget.item == null) {
                appState.addTableItem(newItem);
              } else {
                final index = appState.tableData.indexOf(widget.item!);
                appState.updateTableItem(index, newItem);
              }

              Navigator.pop(context);
            }
          },
          child: Text(widget.item == null ? 'Add' : 'Update'),
        ),
      ],
    );
  }
}