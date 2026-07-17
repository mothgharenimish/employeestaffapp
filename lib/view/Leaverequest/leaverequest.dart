import 'package:employeestaffapp/core/adapativelayout.dart';
import 'package:employeestaffapp/model/leave-request-model.dart';
import 'package:employeestaffapp/model/staffmodel.dart';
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

  Stream<List<LeaveRequestModel>>? _myLeavesStream; // ✅ cached once
  String? _streamStaffId; // ✅ tracks which staff the stream belongs to

  @override
  Widget build(BuildContext context) {
    return AdaptiveLayout(
      mobilePortrait: _mobileUI(),
      mobileLandscape: _mobileUI(),
      tabletPortrait: _tabletUI(),
      tabletLandscape: _tabletUI(),
      websiteMobile: _mobileUI(),
      websiteDesktop: _desktopUI(),
    );
  }

  // ===========================================================
  // MOBILE
  // ===========================================================
  Widget _mobileUI() {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Leave Request",
          style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w600),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openLeaveDialog(context),
        backgroundColor: const Color(0xff5B6FE0),
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text("New Leave", style: TextStyle(color: Colors.white)),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _searchField(compact: true),
              const SizedBox(height: 14),
              Expanded(child: _leaveList(variant: _Variant.mobile)),
            ],
          ),
        ),
      ),
    );
  }

  // ===========================================================
  // TABLET
  // ===========================================================
  Widget _tabletUI() {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Leave Request",
          style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(child: _searchField(compact: false)),
                  const SizedBox(width: 12),
                  SizedBox(height: 46, child: _newLeaveButton(compact: false)),
                ],
              ),
              const SizedBox(height: 16),
              Expanded(child: _leaveList(variant: _Variant.tablet)),
            ],
          ),
        ),
      ),
    );
  }

  // ===========================================================
  // DESKTOP
  // ===========================================================
  Widget _desktopUI() {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(28, 24, 28, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Expanded(
                  child: Text(
                    "Leave Request",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xff2B2D42)),
                  ),
                ),
                SizedBox(width: 260, child: _searchField(compact: false)),
                const SizedBox(width: 12),
                SizedBox(height: 44, child: _newLeaveButton(compact: false)),
              ],
            ),
            const SizedBox(height: 22),
            Expanded(child: _leaveList(variant: _Variant.desktop)),
          ],
        ),
      ),
    );
  }

  // ===========================================================
  // SHARED WIDGETS
  // ===========================================================
  Widget _searchField({required bool compact}) {
    return TextField(
      controller: searchController,
      onChanged: (value) => setState(() => searchText = value.toLowerCase()),
      decoration: InputDecoration(
        hintText: "Search leave...",
        hintStyle: TextStyle(fontSize: compact ? 13 : 14, color: Colors.grey.shade500),
        prefixIcon: Icon(Icons.search, size: compact ? 20 : 22, color: Colors.grey.shade500),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade200),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade200),
        ),
      ),
    );
  }

  Widget _newLeaveButton({required bool compact}) {
    return ElevatedButton.icon(
      onPressed: () => _openLeaveDialog(context),
      icon: const Icon(Icons.add, size: 18),
      label: const Text("New Leave", style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xff5B6FE0),
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  void _openLeaveDialog(BuildContext context) {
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
      builder: (_) => Customleaverequestalert(staff: staff),
    );
  }

  Widget _statTile({
    required String label,
    required String value,
    required Color valueColor,
    required Color bgColor,
    required bool compact,
  }) {
    return Container(
      padding: EdgeInsets.all(compact ? 12 : 16),
      decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(14)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: TextStyle(fontSize: compact ? 20 : 24, fontWeight: FontWeight.bold, color: valueColor),
          ),
          const SizedBox(height: 2),
          Text(label, style: TextStyle(fontSize: compact ? 10 : 11, color: Colors.grey.shade600)),
        ],
      ),
    );
  }

  ({Color bg, Color fg}) _statusColors(String status) {
    switch (status) {
      case 'Approved':
        return (bg: const Color(0xffF0FBF7), fg: const Color(0xff1F7A6C));
      case 'Rejected':
        return (bg: const Color(0xffFDF1F1), fg: const Color(0xffC0392B));
      default:
        return (bg: const Color(0xffFFF8EC), fg: const Color(0xffB87A0E));
    }
  }

  /// ✅ Returns a cached stream — created once per staff.employeeId,
  /// so it stays a single continuous subscription across rebuilds.
  Stream<List<LeaveRequestModel>> _getOrCreateStream(String employeeId) {
    if (_myLeavesStream == null || _streamStaffId != employeeId) {
      _streamStaffId = employeeId;
      _myLeavesStream = context.read<LeaveCubit>().getMyLeaves(employeeId);
    }
    return _myLeavesStream!;
  }

  Widget _leaveList({required _Variant variant}) {
    final staff = context.read<StaffCubit>().state;

    if (staff == null) {
      return const Center(child: Text("Staff not found"));
    }

    final compact = variant != _Variant.desktop;

    return StreamBuilder<List<LeaveRequestModel>>(
      stream: _getOrCreateStream(staff.employeeId), // ✅ cached, not recreated every build
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(child: Text(snapshot.error.toString()));
        }

        List<LeaveRequestModel> leaves = List.from(snapshot.data ?? []);

        if (searchText.isNotEmpty) {
          leaves = leaves.where((leave) {
            return leave.leaveType.toLowerCase().contains(searchText) ||
                leave.reason.toLowerCase().contains(searchText) ||
                leave.fromDate.toLowerCase().contains(searchText) ||
                leave.toDate.toLowerCase().contains(searchText) ||
                leave.finalStatus.toLowerCase().contains(searchText);
          }).toList();
        }

        final totalCount = leaves.length;
        final pendingCount = leaves
            .where((e) => e.finalStatus.isEmpty || e.finalStatus == "Pending")
            .length;
        final approvedCount = leaves.where((e) => e.finalStatus == "Approved").length;
        final rejectedCount = leaves.where((e) => e.finalStatus == "Rejected").length;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            variant == _Variant.mobile || variant == _Variant.tablet
                ? Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _statTile(
                        label: "Total",
                        value: totalCount.toString(),
                        valueColor: const Color(0xff5B6FE0),
                        bgColor: const Color(0xffEEF1FE),
                        compact: compact,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _statTile(
                        label: "Pending",
                        value: pendingCount.toString(),
                        valueColor: const Color(0xffE8A23A),
                        bgColor: const Color(0xffFFF8EC),
                        compact: compact,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: _statTile(
                        label: "Approved",
                        value: approvedCount.toString(),
                        valueColor: const Color(0xff2A9D8F),
                        bgColor: const Color(0xffF0FBF7),
                        compact: compact,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _statTile(
                        label: "Rejected",
                        value: rejectedCount.toString(),
                        valueColor: const Color(0xffE76F51),
                        bgColor: const Color(0xffFDF1F1),
                        compact: compact,
                      ),
                    ),
                  ],
                ),
              ],
            )
                : Row(
              children: [
                Expanded(
                  child: _statTile(
                    label: "Total",
                    value: totalCount.toString(),
                    valueColor: const Color(0xff5B6FE0),
                    bgColor: const Color(0xffEEF1FE),
                    compact: false,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: _statTile(
                    label: "Pending",
                    value: pendingCount.toString(),
                    valueColor: const Color(0xffE8A23A),
                    bgColor: const Color(0xffFFF8EC),
                    compact: false,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: _statTile(
                    label: "Approved",
                    value: approvedCount.toString(),
                    valueColor: const Color(0xff2A9D8F),
                    bgColor: const Color(0xffF0FBF7),
                    compact: false,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: _statTile(
                    label: "Rejected",
                    value: rejectedCount.toString(),
                    valueColor: const Color(0xffE76F51),
                    bgColor: const Color(0xffFDF1F1),
                    compact: false,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Expanded(
              child: leaves.isEmpty
                  ? Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.event_busy_rounded, size: 48, color: Colors.grey.shade300),
                    const SizedBox(height: 12),
                    Text(
                      "No leave requests found",
                      style: TextStyle(fontSize: 15, color: Colors.grey.shade500),
                    ),
                  ],
                ),
              )
                  : ListView.separated(
                itemCount: leaves.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final leave = leaves[index];
                  final status = leave.finalStatus.isEmpty ? "Pending" : leave.finalStatus;
                  final statusColors = _statusColors(status);

                  return Container(
                    padding: EdgeInsets.all(compact ? 14 : 18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(compact ? 16 : 18),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(.04),
                          blurRadius: 14,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: compact ? 42 : 50,
                          height: compact ? 42 : 50,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: const LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [Color(0xff8B93F0), Color(0xff5B6FE0)],
                            ),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            leave.leaveType.isNotEmpty ? leave.leaveType[0].toUpperCase() : "L",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: compact ? 16 : 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      leave.leaveType,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: compact ? 14 : 16,
                                        fontWeight: FontWeight.bold,
                                        color: const Color(0xff2B2D42),
                                      ),
                                    ),
                                  ),
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: compact ? 10 : 14,
                                      vertical: compact ? 5 : 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: statusColors.bg,
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                    child: Text(
                                      status,
                                      style: TextStyle(
                                        color: statusColors.fg,
                                        fontWeight: FontWeight.bold,
                                        fontSize: compact ? 10 : 11,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                "${leave.fromDate} → ${leave.toDate} · ${leave.totalDays} day(s)",
                                style: TextStyle(fontSize: compact ? 11 : 12, color: Colors.grey.shade600),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "Reason: ${leave.reason}",
                                maxLines: compact ? 2 : 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(fontSize: compact ? 12 : 13, color: Colors.grey.shade700),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}

enum _Variant { mobile, tablet, desktop }