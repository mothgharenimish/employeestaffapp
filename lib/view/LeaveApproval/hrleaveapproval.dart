import 'package:employeestaffapp/core/adapativelayout.dart';
import 'package:employeestaffapp/model/leave-request-model.dart';
import 'package:employeestaffapp/model/staffmodel.dart';
import 'package:employeestaffapp/viewmodel/HRLeaveCubit/hrleavecubit.dart';
import 'package:employeestaffapp/viewmodel/staff_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Hrleaveapproval extends StatefulWidget {
  const Hrleaveapproval({super.key});

  @override
  State<Hrleaveapproval> createState() => _HrleaveapprovalState();
}

class _HrleaveapprovalState extends State<Hrleaveapproval> {
  final TextEditingController searchController = TextEditingController();

  String searchText = '';
  DateTime? selectedDate;

  @override
  Widget build(BuildContext context) {
    final leaverequest = context.watch<HrLeaveCubit>().state;
    return AdaptiveLayout(
      mobilePortrait: _mobileUI(),
      mobileLandscape: _mobileUI(),
      tabletPortrait: _mobileUI(),
      tabletLandscape: _mobileUI(),
      websiteMobile: _desktopUI(),
      websiteDesktop: _desktopUI(),
    );
  }

  Widget _mobileUI() {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Employee Leave Approval"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Employee Leave Approval",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: searchController,
              onChanged: (value) {
                setState(() {
                  searchText = value.toLowerCase();
                });
              },
              decoration: InputDecoration(
                hintText: "Search Leave...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                onPressed: _pickDate,
                icon: const Icon(Icons.filter_alt),
                label: const Text("Filter By Date"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigoAccent,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: _leaveList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _desktopUI() {
    return Scaffold(backgroundColor: const Color(0xffF5F7FB), body: _body());
  }

  Widget _body() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          _header(),
          const SizedBox(height: 25),
          Expanded(child: _leaveList()),
        ],
      ),
    );
  }

  Widget _header() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          "Employee Leave Approval",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        Row(
          children: [
            SizedBox(
              width: 250,
              child: TextField(
                controller: searchController,
                onChanged: (value) {
                  setState(() {
                    searchText = value.toLowerCase();
                  });
                },
                decoration: InputDecoration(
                  hintText: "Search Leave...",
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 15),
            ElevatedButton.icon(
              onPressed: _pickDate,
              icon: const Icon(Icons.filter_alt),
              label: const Text("Filter"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigoAccent,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 20,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _leaveList() {
    return StreamBuilder<List<LeaveRequestModel>>(
      stream: context.read<HrLeaveCubit>().getAllLeaves(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(child: Text(snapshot.error.toString()));
        }

        List<LeaveRequestModel> leaves = snapshot.data ?? [];

        if (searchText.isNotEmpty) {
          leaves = leaves.where((leave) {
            return leave.employeeName.toLowerCase().contains(
                  searchText.toLowerCase(),
                ) ||
                leave.employeeId.toLowerCase().contains(
                  searchText.toLowerCase(),
                ) ||
                leave.leaveType.toLowerCase().contains(
                  searchText.toLowerCase(),
                );
          }).toList();
        }

        if (selectedDate != null) {
          final selected =
              "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}";

          leaves = leaves.where((leave) {
            return leave.fromDate == selected;
          }).toList();
        }

        if (leaves.isEmpty) {
          return const Center(
            child: Text(
              "No Leave Request Found",
              style: TextStyle(fontSize: 18),
            ),
          );
        }

        return ListView.separated(
          itemCount: leaves.length,
          separatorBuilder: (context, index) => const SizedBox(height: 20),
          itemBuilder: (context, index) {
            final leave = leaves[index];

            return Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(color: Colors.black12, blurRadius: 10),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundColor: Colors.indigo,
                        child: Text(
                          leave.employeeName.isNotEmpty
                              ? leave.employeeName[0].toUpperCase()
                              : "E",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      const SizedBox(width: 15),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              leave.employeeName,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(leave.employeeId),
                            Text(leave.department),
                          ],
                        ),
                      ),

                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: leave.hrStatus == 'Approved'
                              ? Colors.green.shade100
                              : leave.hrStatus == 'Rejected'
                              ? Colors.red.shade100
                              : Colors.orange.shade100,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Text(
                          leave.hrStatus,
                          style: TextStyle(
                            color: leave.hrStatus == 'Approved'
                                ? Colors.green
                                : leave.hrStatus == 'Rejected'
                                ? Colors.red
                                : Colors.orange,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const Divider(height: 30),

                  Row(
                    children: [
                      Expanded(child: _infoTile("Leave Type", leave.leaveType)),
                      Expanded(child: _infoTile("Days", leave.totalDays)),
                      Expanded(child: _infoTile("From", leave.fromDate)),
                      Expanded(child: _infoTile("To", leave.toDate)),
                    ],
                  ),

                  const SizedBox(height: 15),

                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Reason : ${leave.reason}",
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      OutlinedButton(
                        onPressed: () {
                          _showDescription(leave.description);
                        },
                        child: const Text("View"),
                      ),

                      const SizedBox(width: 10),

                      ElevatedButton(
                        onPressed: () {
                          _approvalDialog(leave, true);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                        ),
                        child: const Text("Approve"),
                      ),

                      const SizedBox(width: 10),

                      ElevatedButton(
                        onPressed: () {
                          _approvalDialog(leave, false);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                        ),
                        child: const Text("Reject"),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _infoTile(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(color: Colors.grey)),
        const SizedBox(height: 5),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }

  void _showDescription(String description) {
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text("Description"),
          content: Text(description),
        );
      },
    );
  }

  void _approvalDialog(LeaveRequestModel leave, bool approve) {
    final remarkController = TextEditingController();

    final StaffModel? hr = context.read<StaffCubit>().state;

    if (hr == null) return;

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: Text(approve ? "Approve Leave" : "Reject Leave"),
          content: TextField(
            controller: remarkController,
            maxLines: 4,
            decoration: const InputDecoration(
              hintText: "Enter Remark",
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () async {
                if (approve) {
                  await context.read<HrLeaveCubit>().approveLeave(
                    leaveId: leave.leaveId,
                    hr: hr,
                    remark: remarkController.text.trim(),
                  );
                } else {
                  await context.read<HrLeaveCubit>().rejectLeave(
                    leaveId: leave.leaveId,
                    hr: hr,
                    remark: remarkController.text.trim(),
                  );
                }

                if (mounted) {
                  Navigator.pop(context);
                }
              },
              child: const Text("Submit"),
            ),
          ],
        );
      },
    );
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2025),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }
}
