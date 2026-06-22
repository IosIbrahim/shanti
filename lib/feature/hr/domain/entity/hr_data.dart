/// Domain data for the HR Dashboard.
class HrData {
  final int totalStaff;
  final int doctors;
  final int nursing;
  final List<StaffCategoryEntry> staffCategories;

  const HrData({
    required this.totalStaff,
    required this.doctors,
    required this.nursing,
    required this.staffCategories,
  });
}

class StaffCategoryEntry {
  final String label;
  final int count;
  const StaffCategoryEntry({required this.label, required this.count});
}
