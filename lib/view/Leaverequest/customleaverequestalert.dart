import 'package:employeestaffapp/core/adapativelayout.dart';
import 'package:employeestaffapp/model/staffmodel.dart';
import 'package:employeestaffapp/viewmodel/LeaveRequestCubit/leaverequestcubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Customleaverequestalert extends StatefulWidget {
  final StaffModel staff;

  const Customleaverequestalert({
    super.key,
    required this.staff,
  });

  @override
  State<Customleaverequestalert> createState() =>
      _CustomleaverequestalertState();
}

class _CustomleaverequestalertState extends State<Customleaverequestalert> {
  final TextEditingController fromDateController = TextEditingController();
  final TextEditingController toDateController = TextEditingController();
  final TextEditingController totalDaysController = TextEditingController();
  final TextEditingController reasonController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  String? selectedLeaveType;
  DateTime? fromDate;
  DateTime? toDate;
  bool isSubmitting = false;

  static const List<_LeaveTypeOption> _leaveTypes = [
    _LeaveTypeOption("Casual Leave", Icons.wb_sunny_rounded, Color(0xff9B5DE5)),
    _LeaveTypeOption("Sick Leave", Icons.local_hospital_rounded, Color(0xff2A9D8F)),
    _LeaveTypeOption("Emergency Leave", Icons.warning_rounded, Color(0xffE76F51)),
    _LeaveTypeOption("Maternity Leave", Icons.child_care_rounded, Color(0xffE8A23A)),
  ];

  @override
  Widget build(BuildContext context) {
    return AdaptiveLayout(
      mobilePortrait: _mobileDialog(),
      mobileLandscape: _dialogContainer(width: 550, isFullscreen: false),
      tabletPortrait: _dialogContainer(width: 650, isFullscreen: false),
      tabletLandscape: _dialogContainer(width: 750, isFullscreen: false),
      websiteMobile: _dialogContainer(width: 850, isFullscreen: false),
      websiteDesktop: _dialogContainer(width: 950, isFullscreen: false),
    );
  }

  /// ===========================================================
  /// MOBILE — fullscreen sheet-style dialog, no floating card feel
  /// ===========================================================
  Widget _mobileDialog() {
    return Dialog.fullscreen(
      backgroundColor: const Color(0xffF5F7FB),
      child: SafeArea(
        child: Column(
          children: [
            _header(compact: true, showCloseAsBar: true),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: _formBody(compact: true),
              ),
            ),
            _actionBar(compact: true),
          ],
        ),
      ),
    );
  }

  /// ===========================================================
  /// TABLET / DESKTOP — floating rounded dialog card
  /// ===========================================================
  Widget _dialogContainer({required double width, required bool isFullscreen}) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        width: width,
        constraints: const BoxConstraints(maxHeight: 680),
        decoration: BoxDecoration(
          color: const Color(0xffF5F7FB),
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.15),
              blurRadius: 30,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _header(compact: false, showCloseAsBar: false),
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: _formBody(compact: false),
              ),
            ),
            _actionBar(compact: false),
          ],
        ),
      ),
    );
  }

  /// ===========================================================
  /// SHARED — header
  /// ===========================================================
  Widget _header({required bool compact, required bool showCloseAsBar}) {
    return Container(
      padding: EdgeInsets.fromLTRB(compact ? 16 : 24, compact ? 14 : 22, compact ? 10 : 16, compact ? 14 : 22),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xff6B2E27), Color(0xff3E1D18)],
        ),
      ),
      child: Row(
        children: [
          Container(
            width: compact ? 40 : 48,
            height: compact ? 40 : 48,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(.12),
              borderRadius: BorderRadius.circular(14),
            ),
            alignment: Alignment.center,
            child: Icon(Icons.event_note_rounded, color: Colors.white, size: compact ? 20 : 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Apply for Leave",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: compact ? 17 : 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  "Fill in the details below",
                  style: TextStyle(color: Colors.white.withOpacity(.6), fontSize: compact ? 11 : 12),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.close_rounded, color: Colors.white),
          ),
        ],
      ),
    );
  }

  /// ===========================================================
  /// SHARED — form body
  /// ===========================================================
  Widget _formBody({required bool compact}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionLabel("Leave Type"),
        const SizedBox(height: 10),
        _leaveTypeSelector(compact: compact),

        const SizedBox(height: 22),

        _sectionLabel("Dates"),
        const SizedBox(height: 10),
        compact
            ? Column(
          children: [
            _dateField(controller: fromDateController, label: "From date", onTap: selectFromDate),
            const SizedBox(height: 12),
            _dateField(controller: toDateController, label: "To date", onTap: selectToDate),
          ],
        )
            : Row(
          children: [
            Expanded(child: _dateField(controller: fromDateController, label: "From date", onTap: selectFromDate)),
            const SizedBox(width: 14),
            Expanded(child: _dateField(controller: toDateController, label: "To date", onTap: selectToDate)),
          ],
        ),

        const SizedBox(height: 12),

        _totalDaysPill(),

        const SizedBox(height: 22),

        _sectionLabel("Reason"),
        const SizedBox(height: 10),
        _inputField(
          controller: reasonController,
          hint: "Short reason for the leave",
          icon: Icons.help_outline_rounded,
        ),

        const SizedBox(height: 22),

        _sectionLabel("Description"),
        const SizedBox(height: 10),
        _inputField(
          controller: descriptionController,
          hint: "Add any additional details",
          icon: Icons.notes_rounded,
          maxLines: 4,
        ),

        const SizedBox(height: 8),
      ],
    );
  }

  Widget _sectionLabel(String text) {
    return Text(
      text,
      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Color(0xff2B2D42)),
    );
  }

  Widget _leaveTypeSelector({required bool compact}) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: _leaveTypes.map((option) {
        final isSelected = selectedLeaveType == option.label;
        return GestureDetector(
          onTap: () => setState(() => selectedLeaveType = option.label),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: isSelected ? option.color.withOpacity(.12) : Colors.white,
              borderRadius: BorderRadius.circular(30),
              border: Border.all(
                color: isSelected ? option.color : Colors.grey.shade200,
                width: isSelected ? 1.4 : 1,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(option.icon, size: 16, color: isSelected ? option.color : Colors.grey.shade500),
                const SizedBox(width: 7),
                Text(
                  option.label,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                    color: isSelected ? option.color : Colors.grey.shade700,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _dateField({
    required TextEditingController controller,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Row(
          children: [
            Icon(Icons.calendar_month_rounded, size: 18, color: Colors.grey.shade500),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: TextStyle(fontSize: 10, color: Colors.grey.shade500)),
                  const SizedBox(height: 2),
                  Text(
                    controller.text.isEmpty ? "Select date" : controller.text,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: controller.text.isEmpty ? Colors.grey.shade400 : const Color(0xff2B2D42),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _totalDaysPill() {
    final hasValue = totalDaysController.text.isNotEmpty;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xffEEF1FE),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.date_range_rounded, size: 16, color: Color(0xff5B6FE0)),
          const SizedBox(width: 8),
          Text(
            hasValue ? "Total: ${totalDaysController.text} day(s)" : "Select both dates to calculate total days",
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: hasValue ? const Color(0xff5B6FE0) : Colors.grey.shade500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _inputField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      style: const TextStyle(fontSize: 13),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(fontSize: 13, color: Colors.grey.shade400),
        prefixIcon: maxLines == 1 ? Icon(icon, size: 18, color: Colors.grey.shade500) : null,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.grey.shade200),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.grey.shade200),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xff5B6FE0)),
        ),
      ),
    );
  }

  Widget _actionBar({required bool compact}) {
    return Container(
      padding: EdgeInsets.all(compact ? 16 : 20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(.04), blurRadius: 10, offset: const Offset(0, -3)),
        ],
      ),
      child: compact
          ? SizedBox(
        width: double.infinity,
        height: 48,
        child: _submitButton(),
      )
          : Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          OutlinedButton(
            onPressed: () => Navigator.pop(context),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(120, 46),
              side: BorderSide(color: Colors.grey.shade300),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text("Cancel", style: TextStyle(fontSize: 14, color: Color(0xff2B2D42))),
          ),
          const SizedBox(width: 12),
          SizedBox(width: 160, height: 46, child: _submitButton()),
        ],
      ),
    );
  }

  Widget _submitButton() {
    return ElevatedButton.icon(
      onPressed: isSubmitting ? null : _handleSubmit,
      icon: isSubmitting
          ? const SizedBox(
        width: 16,
        height: 16,
        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
      )
          : const Icon(Icons.send_rounded, size: 18),
      label: Text(isSubmitting ? "Submitting..." : "Submit Request", style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xff5B6FE0),
        foregroundColor: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  // ===========================================================
  // LOGIC — unchanged from original
  // ===========================================================
  Future<void> selectFromDate() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      setState(() {
        fromDate = pickedDate;
        fromDateController.text = "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
      });
    }
    calculateTotalDays();
  }

  Future<void> selectToDate() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: fromDate ?? DateTime.now(),
      firstDate: fromDate ?? DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      setState(() {
        toDate = pickedDate;
        toDateController.text = "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
      });
    }
    calculateTotalDays();
  }

  void calculateTotalDays() {
    if (fromDate != null && toDate != null) {
      int days = toDate!.difference(fromDate!).inDays + 1;
      setState(() {
        totalDaysController.text = days.toString();
      });
    }
  }

  Future<void> _handleSubmit() async {
    if (selectedLeaveType == null ||
        fromDateController.text.isEmpty ||
        toDateController.text.isEmpty ||
        reasonController.text.trim().isEmpty ||
        descriptionController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields")),
      );
      return;
    }

    setState(() => isSubmitting = true);

    await context.read<LeaveCubit>().applyLeave(
      staff: widget.staff,
      leaveType: selectedLeaveType!,
      reason: reasonController.text.trim(),
      description: descriptionController.text.trim(),
      fromDate: fromDateController.text,
      toDate: toDateController.text,
      totalDays: totalDaysController.text,
    );

    if (mounted) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Leave request submitted successfully")),
      );
    }
  }
}

class _LeaveTypeOption {
  final String label;
  final IconData icon;
  final Color color;

  const _LeaveTypeOption(this.label, this.icon, this.color);
}