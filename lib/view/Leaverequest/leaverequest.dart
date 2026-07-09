import 'package:employeestaffapp/core/adapativelayout.dart';
import 'package:employeestaffapp/model/leave-request-model.dart';
import 'package:employeestaffapp/view/Leaverequest/customleaverequestalert.dart';
import 'package:employeestaffapp/viewmodel/LeaveRequestCubit/leaverequestcubit.dart';
import 'package:employeestaffapp/viewmodel/staff_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Leaverequest extends StatefulWidget {
  const Leaverequest({super.key});

  @override
  State<Leaverequest> createState() => _LeaverequestState();
}

class _LeaverequestState extends State<Leaverequest> {
  final TextEditingController searchController = TextEditingController();

  String searchText = '';

  @override
  Widget build(BuildContext context) {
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
        title: const Text("Leave Request"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Employee Leave Request",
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
                onPressed: () {
                  final staff = context.read<StaffCubit>().state;

                  if (staff == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Staff data not loaded"),
                      ),
                    );
                    return;
                  }

                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (_) {
                      return Customleaverequestalert(
                        staff: staff,
                      );
                    },
                  );
                },
                icon: const Icon(Icons.add),
                label: const Text("Leave Request"),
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
          "Employee Leave Request",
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
              onPressed: () {
                final staff = context.read<StaffCubit>().state;

                if (staff == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Staff data not loaded")),
                  );
                  return;
                }

                showDialog(
                  context: context,
                  barrierDismissible: false,
                  builder: (_) {
                    return Customleaverequestalert(staff: staff);
                  },
                );
              },
              icon: const Icon(Icons.add),
              label: const Text("Leave Request"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigoAccent,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 20,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _summaryCards() {
    return Row(
      children: [
        Expanded(child: _card("Total", "12", Icons.list_alt, Colors.blue)),
        const SizedBox(width: 15),
        Expanded(
          child: _card("Pending", "4", Icons.pending_actions, Colors.orange),
        ),
        const SizedBox(width: 15),
        Expanded(
          child: _card("Approved", "6", Icons.check_circle, Colors.green),
        ),
        const SizedBox(width: 15),
        Expanded(child: _card("Rejected", "2", Icons.cancel, Colors.red)),
      ],
    );
  }

  Widget _card(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 35),
          const SizedBox(height: 10),
          Text(
            value,
            style: TextStyle(
              fontSize: 28,
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(title, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _leaveList() {
    final staff = context.read<StaffCubit>().state;

    if (staff == null) {
      return const Center(child: Text("Staff not found"));
    }

    return StreamBuilder<List<LeaveRequestModel>>(
      stream: context.read<LeaveCubit>().getMyLeaves(staff.employeeId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(child: Text(snapshot.error.toString()));
        }

        List<LeaveRequestModel> leaves = List.from(snapshot.data ?? []);

        // Search Functionality
        if (searchText.isNotEmpty) {
          leaves = leaves.where((leave) {
            return leave.leaveType.toLowerCase().contains(
                  searchText.toLowerCase(),
                ) ||
                leave.reason.toLowerCase().contains(searchText.toLowerCase()) ||
                leave.fromDate.toLowerCase().contains(
                  searchText.toLowerCase(),
                ) ||
                leave.toDate.toLowerCase().contains(searchText.toLowerCase()) ||
                leave.finalStatus.toLowerCase().contains(
                  searchText.toLowerCase(),
                );
          }).toList();
        }

        final totalCount = leaves.length;

        final pendingCount = leaves
            .where((e) => e.finalStatus.isEmpty || e.finalStatus == "Pending")
            .length;

        final approvedCount = leaves
            .where((e) => e.finalStatus == "Approved")
            .length;

        final rejectedCount = leaves
            .where((e) => e.finalStatus == "Rejected")
            .length;

        return Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: _card(
                    "Total",
                    totalCount.toString(),
                    Icons.list_alt,
                    Colors.blue,
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: _card(
                    "Pending",
                    pendingCount.toString(),
                    Icons.pending_actions,
                    Colors.orange,
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: _card(
                    "Approved",
                    approvedCount.toString(),
                    Icons.check_circle,
                    Colors.green,
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: _card(
                    "Rejected",
                    rejectedCount.toString(),
                    Icons.cancel,
                    Colors.red,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            Expanded(
              child: leaves.isEmpty
                  ? Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Center(
                        child: Text(
                          "No Leave Request Found",
                          style: TextStyle(fontSize: 18),
                        ),
                      ),
                    )
                  : Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: const [
                          BoxShadow(color: Colors.black12, blurRadius: 10),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Recent Leave Requests",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Expanded(
                            child: ListView.builder(
                              itemCount: leaves.length,
                              itemBuilder: (context, index) {
                                final leave = leaves[index];

                                Color statusColor = Colors.orange;

                                String status = leave.finalStatus.isEmpty
                                    ? "Pending"
                                    : leave.finalStatus;

                                if (status == "Approved") {
                                  statusColor = Colors.green;
                                } else if (status == "Rejected") {
                                  statusColor = Colors.red;
                                }

                                return Card(
                                  margin: const EdgeInsets.only(bottom: 15),
                                  elevation: 3,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(15),
                                    child: Row(
                                      children: [
                                        CircleAvatar(
                                          radius: 28,
                                          backgroundColor: Colors.indigo,
                                          child: Text(
                                            leave.leaveType[0].toUpperCase(),
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 15),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                leave.leaveType,
                                                style: const TextStyle(
                                                  fontSize: 17,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              const SizedBox(height: 5),
                                              Text(
                                                "${leave.fromDate} - ${leave.toDate}",
                                              ),
                                              const SizedBox(height: 5),
                                              Text("Reason : ${leave.reason}"),
                                              const SizedBox(height: 5),
                                              Text(
                                                "Total Days : ${leave.totalDays}",
                                              ),
                                            ],
                                          ),
                                        ),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 15,
                                            vertical: 8,
                                          ),
                                          decoration: BoxDecoration(
                                            color: statusColor.withOpacity(
                                              0.15,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              30,
                                            ),
                                          ),
                                          child: Text(
                                            status,
                                            style: TextStyle(
                                              color: statusColor,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
            ),
          ],
        );
      },
    );
  }
}
