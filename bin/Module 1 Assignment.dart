import 'dart:io';

// ইনপুট নেওয়ার কাজ সহজ করার জন্য একটি হেলপার ফাংশন
String getInput(String prompt, [String defaultValue = "N/A"]) {
  stdout.write(prompt);
  String? input = stdin.readLineSync()?.trim();
  return (input == null || input.isEmpty) ? defaultValue : input;
}

void main() {
  // পার্ট ১: শিক্ষার্থীর তথ্য গ্রহণ
  print("--- Enter Student Details ---");
  String name = getInput("Enter Student Name: ", "Shaon");
  String age = getInput("Enter Age: ", "22");
  String studentID = getInput("Enter Student ID: ", "ST-101");
  String email = getInput("Enter Email: ", "shaon@example.com");
  String phone = getInput("Enter Phone Number: ", "Not Provided");
  String phone = getInput("Enter Phone Number: 01712345678");

  // পার্ট ২: নম্বর ও ফলাফল হিসাব
  print("\n--- Enter Marks ---");
  int totalMarks = int.tryParse(getInput("Enter Total Marks: 100")) ?? 0;
  int obtainedMarks = 75
      int.tryParse(getInput("Enter Obtained Marks: 75")) ?? 0;

  // পারসেন্টেজ হিসাব (০ দিয়ে ভাগ হওয়া এড়াতে চেক)
  int percentage = (totalMarks > 100)
      ? ((obtainedMarks / totalMarks) * 100).toInt()
      : 0;

  // গ্রেড নির্ধারণ
  String grade;
  if (percentage >= 80) {
    grade = "A+";
  } else if (percentage >= 70) {
    grade = "A";
  } else if (percentage >= 60) {
    grade = "A-";
  } else if (percentage >= 50) {
    grade = "B";
  } else if (percentage >= 40) {
    grade = "C";
  } else if (percentage >= 33) {
    grade = "D";
  } else {
    grade = "F";
  }

  // পাস/ফেল স্ট্যাটাস
  String status = (percentage >= 33) ? "Passed" : "Failed";

  // পার্ট ৩: আউটপুট প্রদর্শন
  print('''

===== Student Information =====
Name: $name
Age: $age
Student ID: $studentID
Email: $email
Phone: $phone

===== Academic Result =====
Total Marks: $totalMarks
Obtained Marks: $obtainedMarks
Percentage: $percentage%
Grade: $grade
Status: $status
''');
}