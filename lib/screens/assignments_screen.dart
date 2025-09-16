import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../providers/time_management_provider.dart';
import '../models/assignment.dart';
import '../widgets/assignment_card.dart';
import '../widgets/add_assignment_dialog.dart';

class AssignmentsScreen extends ConsumerStatefulWidget {
  const AssignmentsScreen({super.key});

  @override
  ConsumerState<AssignmentsScreen> createState() => _AssignmentsScreenState();
}

class _AssignmentsScreenState extends ConsumerState<AssignmentsScreen> {
  AssignmentStatus? _selectedStatus;
  AssignmentPriority? _selectedPriority;

  @override
  Widget build(BuildContext context) {
    final assignments = ref.watch(assignmentsProvider);
    final filteredAssignments = _getFilteredAssignments(assignments);

    return Scaffold(
      body: Column(
        children: [
          // Filters
          Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<AssignmentStatus?>(
                    value: _selectedStatus,
                    decoration: const InputDecoration(
                      labelText: 'Status',
                      border: OutlineInputBorder(),
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    ),
                    items: [
                      const DropdownMenuItem<AssignmentStatus?>(
                        value: null,
                        child: Text('All Status'),
                      ),
                      ...AssignmentStatus.values
                          .map((status) => DropdownMenuItem(
                                value: status,
                                child: Text(_getStatusLabel(status)),
                              )),
                    ],
                    onChanged: (value) {
                      setState(() {
                        _selectedStatus = value;
                      });
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButtonFormField<AssignmentPriority?>(
                    value: _selectedPriority,
                    decoration: const InputDecoration(
                      labelText: 'Priority',
                      border: OutlineInputBorder(),
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    ),
                    items: [
                      const DropdownMenuItem<AssignmentPriority?>(
                        value: null,
                        child: Text('All Priority'),
                      ),
                      ...AssignmentPriority.values
                          .map((priority) => DropdownMenuItem(
                                value: priority,
                                child: Text(_getPriorityLabel(priority)),
                              )),
                    ],
                    onChanged: (value) {
                      setState(() {
                        _selectedPriority = value;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),

          // Assignments List
          Expanded(
            child: filteredAssignments.isEmpty
                ? _buildEmptyState()
                : RefreshIndicator(
                    onRefresh: () async {
                      ref.invalidate(assignmentsProvider);
                    },
                    child: ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: filteredAssignments.length,
                      itemBuilder: (context, index) {
                        final assignment = filteredAssignments[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: AssignmentCard(
                            assignment: assignment,
                            onEdit: () =>
                                _showEditAssignmentDialog(context, assignment),
                            onDelete: () => _deleteAssignment(assignment),
                            onStatusChange: (newStatus) =>
                                _updateAssignmentStatus(assignment, newStatus),
                          ),
                        );
                      },
                    ),
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddAssignmentDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  List<Assignment> _getFilteredAssignments(List<Assignment> assignments) {
    var filtered = assignments;

    if (_selectedStatus != null) {
      filtered = filtered.where((a) => a.status == _selectedStatus).toList();
    }

    if (_selectedPriority != null) {
      filtered =
          filtered.where((a) => a.priority == _selectedPriority).toList();
    }

    // Sort by due date and priority
    filtered.sort((a, b) {
      final statusComparison =
          _getStatusOrder(a.status).compareTo(_getStatusOrder(b.status));
      if (statusComparison != 0) return statusComparison;

      final priorityComparison = _getPriorityOrder(b.priority)
          .compareTo(_getPriorityOrder(a.priority));
      if (priorityComparison != 0) return priorityComparison;

      return a.dueDate.compareTo(b.dueDate);
    });

    return filtered;
  }

  int _getStatusOrder(AssignmentStatus status) {
    switch (status) {
      case AssignmentStatus.notStarted:
        return 0;
      case AssignmentStatus.inProgress:
        return 1;
      case AssignmentStatus.underReview:
        return 2;
      case AssignmentStatus.completed:
        return 3;
      case AssignmentStatus.submitted:
        return 4;
    }
  }

  int _getPriorityOrder(AssignmentPriority priority) {
    switch (priority) {
      case AssignmentPriority.urgent:
        return 4;
      case AssignmentPriority.high:
        return 3;
      case AssignmentPriority.medium:
        return 2;
      case AssignmentPriority.low:
        return 1;
    }
  }

  String _getStatusLabel(AssignmentStatus status) {
    switch (status) {
      case AssignmentStatus.notStarted:
        return 'Not Started';
      case AssignmentStatus.inProgress:
        return 'In Progress';
      case AssignmentStatus.underReview:
        return 'Under Review';
      case AssignmentStatus.completed:
        return 'Completed';
      case AssignmentStatus.submitted:
        return 'Submitted';
    }
  }

  String _getPriorityLabel(AssignmentPriority priority) {
    switch (priority) {
      case AssignmentPriority.low:
        return 'Low';
      case AssignmentPriority.medium:
        return 'Medium';
      case AssignmentPriority.high:
        return 'High';
      case AssignmentPriority.urgent:
        return 'Urgent';
    }
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.assignment_outlined,
            size: 80,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            'No Assignments',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: Colors.grey[600],
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Add your first assignment to get started',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey[500],
                ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () => _showAddAssignmentDialog(context),
            icon: const Icon(Icons.add),
            label: const Text('Add Assignment'),
          ),
        ],
      ),
    );
  }

  void _showAddAssignmentDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AddAssignmentDialog(
        onAdd: (assignment) {
          ref.read(assignmentsProvider.notifier).addAssignment(assignment);
        },
      ),
    );
  }

  void _showEditAssignmentDialog(BuildContext context, Assignment assignment) {
    showDialog(
      context: context,
      builder: (context) => AddAssignmentDialog(
        assignment: assignment,
        onAdd: (updatedAssignment) {
          ref
              .read(assignmentsProvider.notifier)
              .updateAssignment(updatedAssignment);
        },
      ),
    );
  }

  void _deleteAssignment(Assignment assignment) {
    ref.read(assignmentsProvider.notifier).deleteAssignment(assignment.id);
  }

  void _updateAssignmentStatus(
      Assignment assignment, AssignmentStatus newStatus) {
    final updatedAssignment = assignment.copyWith(status: newStatus);
    ref.read(assignmentsProvider.notifier).updateAssignment(updatedAssignment);
  }
}
