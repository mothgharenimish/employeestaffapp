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
  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: AdaptiveLayout(
        mobilePortrait: mobilePotraitLeaveRequestUI(),
        mobileLandscape: mobileLandscapeLeaveRequestUI(),
        tabletPortrait: tabletPotraitLeaveRequestUI(),
        tabletLandscape: tabletLandscapeLeaveRequestUI(),
        websiteMobile: websiteMobileLeaveRequestUI(),
        websiteDesktop: websiteDesktopLeaveRequestUI(),
      ),
    );
  }

  Widget mobilePotraitLeaveRequestUI() => buildDialogContainer(double.infinity);

  Widget mobileLandscapeLeaveRequestUI() => buildDialogContainer(550);

  Widget tabletPotraitLeaveRequestUI() => buildDialogContainer(650);

  Widget tabletLandscapeLeaveRequestUI() => buildDialogContainer(750);

  Widget websiteMobileLeaveRequestUI() => buildDialogContainer(850);

  Widget websiteDesktopLeaveRequestUI() => buildDialogContainer(950);

  final TextEditingController fromDateController =
  TextEditingController();

  final TextEditingController toDateController =
  TextEditingController();

  final TextEditingController totalDaysController =
  TextEditingController();

  final TextEditingController reasonController =
  TextEditingController();

  final TextEditingController descriptionController =
  TextEditingController();

  String? selectedLeaveType;

  DateTime? fromDate;
  DateTime? toDate;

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
        fromDateController.text =
        "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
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
        toDateController.text =
        "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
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

  Widget buildDialogContainer(double width) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade100,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.event_note,
                    color: Colors.blue,
                    size: 30,
                  ),
                ),
                const SizedBox(width: 15),
                const Expanded(
                  child: Text(
                    "Leave Request",
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                ),
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.close),
                ),
              ],
            ),

            const SizedBox(height: 30),

            const Text(
              "Leave Type",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),

            const SizedBox(height: 10),

            DropdownButtonFormField<String>(
              value: selectedLeaveType,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              items: const [
                DropdownMenuItem(
                  value: "Casual Leave",
                  child: Text("Casual Leave"),
                ),
                DropdownMenuItem(
                  value: "Sick Leave",
                  child: Text("Sick Leave"),
                ),
                DropdownMenuItem(
                  value: "Emergency Leave",
                  child: Text("Emergency Leave"),
                ),
                DropdownMenuItem(
                  value: "Maternity Leave",
                  child: Text("Maternity Leave"),
                ),
              ],
              onChanged: (value) {
                selectedLeaveType = value;
              },
            ),

            const SizedBox(height: 25),

            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: fromDateController,
                    readOnly: true,
                    onTap: selectFromDate,
                    decoration: InputDecoration(
                      labelText: "From Date",
                      prefixIcon: const Icon(Icons.calendar_month),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: TextFormField(
                    controller: toDateController,
                    readOnly: true,
                    onTap: selectToDate,
                    decoration: InputDecoration(
                      labelText: "To Date",
                      prefixIcon: const Icon(Icons.calendar_month),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            TextFormField(
              controller: totalDaysController,
              readOnly: true,
              decoration: InputDecoration(
                labelText: "Total Days",
                prefixIcon: const Icon(Icons.date_range),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),

            const SizedBox(height: 25),

            TextFormField(
              controller: reasonController,
              decoration: InputDecoration(
                labelText: "Reason",
                prefixIcon: const Icon(Icons.help_outline),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),

            const SizedBox(height: 25),

            TextFormField(
              maxLines: 4,
              controller: descriptionController,
              decoration: InputDecoration(
                labelText: "Description",
                alignLabelWithHint: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),

            const SizedBox(height: 35),

            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                OutlinedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(130, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: const Text("Cancel", style: TextStyle(fontSize: 16)),
                ),

                const SizedBox(width: 15),

                ElevatedButton.icon(
                  onPressed: () async {
                    if (selectedLeaveType == null ||
                        fromDateController.text.isEmpty ||
                        toDateController.text.isEmpty ||
                        reasonController.text.trim().isEmpty ||
                        descriptionController.text.trim().isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Please fill all fields"),
                        ),
                      );
                      return;
                    }

                    await context.read<LeaveCubit>().applyLeave(
                      staff: widget.staff,
                      leaveType: selectedLeaveType!,
                      reason: reasonController.text.trim(),
                      description:
                      descriptionController.text.trim(),
                      fromDate: fromDateController.text,
                      toDate: toDateController.text,
                      totalDays: totalDaysController.text,
                    );

                    if (mounted) {
                      Navigator.pop(context);

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content:
                          Text("Leave request submitted successfully"),
                        ),
                      );
                    }
                  },
                  icon: const Icon(Icons.send),
                  label: const Text("Submit", style: TextStyle(fontSize: 16)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff2563EB),
                    foregroundColor: Colors.white,
                    minimumSize: const Size(150, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
