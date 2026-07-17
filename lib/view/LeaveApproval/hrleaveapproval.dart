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
          "Leave Approval",
          style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w600),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _searchField(compact: true),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                height: 44,
                child: _filterButton(compact: true),
              ),
              const SizedBox(height: 14),
              Expanded(child: _leaveList(cardVariant: _CardVariant.mobile)),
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
          "Leave Approval",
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
                  SizedBox(height: 46, child: _filterButton(compact: false)),
                ],
              ),
              const SizedBox(height: 16),
              Expanded(child: _leaveList(cardVariant: _CardVariant.tablet)),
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
                    "Leave Approval",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xff2B2D42)),
                  ),
                ),
                SizedBox(width: 240, child: _searchField(compact: false)),
                const SizedBox(width: 12),
                SizedBox(height: 44, child: _filterButton(compact: false)),
              ],
            ),
            const SizedBox(height: 22),
            // ✅ single column list on desktop too (for now) — safer,
            // avoids the GridView/aspect-ratio path entirely while we debug
            Expanded(child: _leaveList(cardVariant: _CardVariant.desktop)),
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
      onChanged: (value) {
        setState(() => searchText = value.toLowerCase());
      },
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

  Widget _filterButton({required bool compact}) {
    return ElevatedButton.icon(
      onPressed: _pickDate,
      icon: Icon(Icons.filter_alt_rounded, size: compact ? 18 : 20),
      label: Text(
        selectedDate == null
            ? "Filter"
            : "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xff5B6FE0),
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  // ✅ Reverted to calling getAllLeaves() directly, matching your
  // original working version — no stream caching.
  Widget _leaveList({required _CardVariant cardVariant}) {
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
            return leave.employeeName.toLowerCase().contains(searchText) ||
                leave.employeeId.toLowerCase().contains(searchText) ||
                leave.leaveType.toLowerCase().contains(searchText);
          }).toList();
        }

        if (selectedDate != null) {
          final selected =
              "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}";
          leaves = leaves.where((leave) => leave.fromDate == selected).toList();
        }

        if (leaves.isEmpty) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.inbox_rounded, size: 48, color: Colors.grey.shade300),
                const SizedBox(height: 12),
                Text(
                  "No leave requests found",
                  style: TextStyle(fontSize: 15, color: Colors.grey.shade500),
                ),
              ],
            ),
          );
        }

        // ✅ plain ListView for ALL variants for now — GridView removed
        // while we isolate the bug.
        return ListView.separated(
          itemCount: leaves.length,
          separatorBuilder: (context, index) => const SizedBox(height: 14),
          itemBuilder: (context, index) => _leaveCard(leaves[index], cardVariant),
        );
      },
    );
  }

  Widget _leaveCard(LeaveRequestModel leave, _CardVariant variant) {
    final compact = variant != _CardVariant.desktop;
    final statusColors = _statusColors(leave.hrStatus);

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
      // ✅ mainAxisSize.min — was previously relying on Expanded's bounded
      // height via GridView; now content just sizes to itself in a ListView.
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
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
                  leave.employeeName.isNotEmpty ? leave.employeeName[0].toUpperCase() : "E",
                  style: TextStyle(color: Colors.white, fontSize: compact ? 16 : 18, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      leave.employeeName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: compact ? 14 : 16, fontWeight: FontWeight.bold, color: const Color(0xff2B2D42)),
                    ),
                    Text(
                      "${leave.employeeId} · ${leave.department}",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: compact ? 11 : 12, color: Colors.grey.shade500),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: compact ? 10 : 14, vertical: compact ? 5 : 6),
                decoration: BoxDecoration(
                  color: statusColors.bg,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Text(
                  leave.hrStatus,
                  style: TextStyle(color: statusColors.fg, fontWeight: FontWeight.bold, fontSize: compact ? 10 : 11),
                ),
              ),
            ],
          ),

          Divider(height: compact ? 20 : 26, color: Colors.grey.shade100),

          Row(
            children: [
              Expanded(child: _infoTile("Type", leave.leaveType, compact)),
              Expanded(child: _infoTile("Days", leave.totalDays, compact)),
              Expanded(child: _infoTile("From", leave.fromDate, compact)),
              Expanded(child: _infoTile("To", leave.toDate, compact)),
            ],
          ),

          const SizedBox(height: 10),

          Text(
            "Reason: ${leave.reason}",
            style: TextStyle(fontSize: compact ? 12 : 13, color: Colors.grey.shade700),
          ),

          const SizedBox(height: 14),

          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              OutlinedButton(
                onPressed: () => _showDescription(leave.description),
                style: OutlinedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: compact ? 10 : 14, vertical: compact ? 6 : 8),
                  side: BorderSide(color: Colors.grey.shade300),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: Text("View", style: TextStyle(fontSize: compact ? 12 : 13, color: Colors.grey.shade700)),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: () => _approvalDialog(leave, true),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff2A9D8F),
                  padding: EdgeInsets.symmetric(horizontal: compact ? 12 : 16, vertical: compact ? 6 : 8),
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: Text("Approve", style: TextStyle(fontSize: compact ? 12 : 13, fontWeight: FontWeight.w600)),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: () => _approvalDialog(leave, false),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xffE76F51),
                  padding: EdgeInsets.symmetric(horizontal: compact ? 12 : 16, vertical: compact ? 6 : 8),
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: Text("Reject", style: TextStyle(fontSize: compact ? 12 : 13, fontWeight: FontWeight.w600)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _infoTile(String title, String value, bool compact) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: TextStyle(color: Colors.grey.shade500, fontSize: compact ? 10 : 11)),
        const SizedBox(height: 3),
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: compact ? 12 : 13, color: const Color(0xff2B2D42)),
        ),
      ],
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

  void _showDescription(String description) {
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Text("Description"),
          content: Text(description.isEmpty ? "No additional description provided." : description),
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
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Text(approve ? "Approve leave" : "Reject leave"),
          content: TextField(
            controller: remarkController,
            maxLines: 4,
            decoration: InputDecoration(
              hintText: "Enter remark",
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: approve ? const Color(0xff2A9D8F) : const Color(0xffE76F51),
              ),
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

                if (mounted) Navigator.pop(context);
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
      setState(() => selectedDate = picked);
    }
  }
}

enum _CardVariant { mobile, tablet, desktop }