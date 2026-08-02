import 'dart:convert';

class MockData {
  static const bool useMock = true;

  static String getResponseFor(String url, {String method = 'GET'}) {
    final uri = Uri.parse(url);
    final path = uri.path;

    if (method == 'POST') {
      if (path.contains('/login')) {
        return jsonEncode({
          "success": true,
          "status_code": 200,
          "data": {
            "token": "mock_jwt_token_123456789",
            "name": "Test User"
          },
          "message": "Login successful"
        });
      }
      if (path.contains('/user-attendance')) {
        return jsonEncode({
          "success": true,
          "status_code": 200,
          "message": "Attendance marked successfully"
        });
      }
      if (path.contains('/apply-leave')) {
        return jsonEncode({
          "success": true,
          "status_code": 201,
          "message": "Leave application submitted successfully"
        });
      }
      if (path.contains('/apply-regularization')) {
        return jsonEncode({
          "success": true,
          "status_code": 200,
          "message": "Regularization request submitted"
        });
      }
      if (path.contains('/create-resign')) {
        return jsonEncode({
          "success": true,
          "status_code": 200,
          "message": "Resignation request submitted"
        });
      }
      if (path.contains('/add-reimbursement')) {
        return jsonEncode({
          "success": true,
          "status_code": 200,
          "message": "Reimbursement claim added"
        });
      }
      if (path.contains('/add-user-deviceToken')) {
        return jsonEncode({
          "success": true,
          "status_code": 200,
          "message": "Device token updated"
        });
      }
    }

    if (method == 'GET') {
      if (path.contains('/get-user')) {
        return jsonEncode({
          "success": true,
          "status_code": 200,
          "data": [
            {
              "id": 1,
              "userid": "rdnet0001690",
              "first_name": "John",
              "last_name": "Doe",
              "email": "test@example.com",
              "phone_number": "9876543210",
              "email_verified_at": "2026-08-01 00:00:00",
              "status": "active",
              "type": "employee",
              "work_location": "wfh",
              "created_at": "2026-08-01 00:00:00",
              "updated_at": "2026-08-01 00:00:00"
            }
          ],
          "professionalDetails": [
            {
              "id": 1,
              "userid": "rdnet0001690",
              "designation": "Software Engineer",
              "experience": "2.5 Years",
              "skills": "Flutter, Dart, Node.js",
              "joining_date": "2024-01-15",
              "termination_date": null,
              "termination_reason": null,
              "created_at": "2026-08-01 00:00:00",
              "updated_at": "2026-08-01 00:00:00"
            }
          ],
          "personalDetails": [
            {
              "id": 1,
              "userid": "rdnet0001690",
              "src": "https://picsum.photos/200",
              "mime_type": "image/jpeg",
              "gender": "Male",
              "dob": "1998-05-12",
              "bio": "Passionate mobile developer building cross-platform apps.",
              "address": "123 Technology Park",
              "address2": "Suite 500",
              "state": "California",
              "city": "San Jose",
              "zipcode": "95110",
              "country": "USA",
              "address_type": "Permanent",
              "created_at": "2026-08-01 00:00:00",
              "updated_at": "2026-08-01 00:00:00"
            }
          ],
          "familyDetails": [
            {
              "id": 1,
              "userid": "rdnet0001690",
              "father_name": "Robert Doe",
              "mother_name": "Mary Doe",
              "personal_email": "johndoe.personal@example.com",
              "alternate_contact": "9876543211",
              "family_address": "456 Family Lane, California",
              "created_at": "2026-08-01 00:00:00",
              "updated_at": "2026-08-01 00:00:00"
            }
          ],
          "bankDetails": [
            {
              "id": 1,
              "userid": "rdnet0001690",
              "bank_name": "Silicon Valley Bank",
              "account_no": "999888777666",
              "ifsc_code": "SVB0009998",
              "branch_name": "Tech Hub",
              "bank_address": "Tech Plaza, San Jose",
              "pan_card": "ABCDE1234F",
              "aadhar_card": "123456789012",
              "created_at": "2026-08-01 00:00:00",
              "updated_at": "2026-08-01 00:00:00"
            }
          ],
          "message": "Fetched user details successfully"
        });
      }
      if (path.contains('/get-attendance')) {
        return jsonEncode({
          "success": true,
          "status_code": 200,
          "data": [
            {
              "id": 1,
              "userid": "rdnet0001690",
              "email": "test@example.com",
              "year": "2026",
              "month": "August",
              "att_date": "2026-08-01",
              "att_day": "Saturday",
              "att_status": "Present",
              "holiday": "No",
              "in_time": "09:05 AM",
              "out_time": "06:10 PM",
              "total_hours": "9h 5m",
              "is_late": "No",
              "current_address": "123 Technology Park",
              "coordinate": "37.7749,-122.4194",
              "comments": "On time",
              "created_at": "2026-08-01 18:10:00",
              "updated_at": "2026-08-01 18:10:00"
            }
          ],
          "attendanceCount": {
            "presentCount": 1,
            "lateCount": 0,
            "halfDayCount": 0,
            "absentCount": 0,
            "leaveCount": 0,
            "daysInMonth": 31,
            "workingDays": 21,
            "workedInMonth": "1",
            "totalWorkHourInMonth": 9
          },
          "message": "Fetched attendance history"
        });
      }
      if (path.contains('/getWorkingDays')) {
        return jsonEncode({
          "success": true,
          "status_code": 200,
          "data": [
            {
              "presentCount": 20,
              "lateCount": 2,
              "halfDayCount": 0,
              "absentCount": 1,
              "leaveCount": 1,
              "daysInMonth": 31,
              "workingDays": 22,
              "workedInMonth": "22",
              "totalWorkHourInMonth": 180
            }
          ],
          "message": "Fetched monthly work summaries"
        });
      }
      if (path.contains('/getTodaysAttendance')) {
        return jsonEncode({
          "success": true,
          "status_code": 200,
          "data": [
            {
              "id": 1,
              "userid": "rdnet0001690",
              "email": "test@example.com",
              "year": "2026",
              "month": "August",
              "att_date": "2026-08-01",
              "att_day": "Saturday",
              "att_status": "Present",
              "holiday": "No",
              "in_time": "09:05 AM",
              "out_time": "",
              "total_hours": "",
              "is_late": "No",
              "comments": "Clocked in",
              "created_at": "2026-08-01 09:05:00",
              "updated_at": "2026-08-01 09:05:00"
            }
          ],
          "message": "Today's attendance status fetched"
        });
      }
      if (path.contains('/get-office')) {
        return jsonEncode({
          "success": true,
          "status_code": 200,
          "data": [
            {
              "id": 1,
              "office_location": "Main Office",
              "latitude": "37.7749",
              "longitude": "-122.4194",
              "created_at": "2026-08-01 00:00:00",
              "updated_at": "2026-08-01 00:00:00"
            }
          ],
          "message": "Office location fetched"
        });
      }
      if (path.contains('/get-leave-status')) {
        return jsonEncode({
          "success": true,
          "status_code": 200,
          "data": [
            {
              "id": 1,
              "userid": "rdnet0001690",
              "email": "test@example.com",
              "total_leave": "24",
              "bal_leave": "18",
              "created_at": "2026-08-01 00:00:00",
              "updated_at": "2026-08-01 00:00:00"
            }
          ],
          "message": "Leave balance fetched"
        });
      }
      if (path.contains('/get-leave')) {
        return jsonEncode({
          "success": true,
          "status_code": 200,
          "data": [
            {
              "id": 1,
              "userid": "rdnet0001690",
              "email": "test@example.com",
              "start_date": "2026-08-10",
              "end_date": "2026-08-12",
              "reason": "Personal work",
              "status": "Approved",
              "appliedOn": "2026-08-01",
              "created_at": "2026-08-01 10:00:00",
              "updated_at": "2026-08-01 12:00:00"
            }
          ],
          "message": "Leave history loaded"
        });
      }
      if (path.contains('/get-holidays')) {
        return jsonEncode({
          "success": true,
          "status_code": 200,
          "data": [
            {
              "id": 1,
              "holiday_date": "2026-08-15",
              "holiday_name": "Independence Day",
              "month": "August",
              "year": "2026",
              "created_at": "2026-08-01 00:00:00",
              "updated_at": "2026-08-01 00:00:00"
            }
          ],
          "message": "Public holidays loaded"
        });
      }
      if (path.contains('/get-user-notification')) {
        return jsonEncode({
          "success": true,
          "status_code": 200,
          "data": [],
          "message": "Fetched notifications successfully"
        });
      }
      if (path.contains('/get-regularization')) {
        return jsonEncode({
          "success": true,
          "status_code": 200,
          "data": [
            {
              "id": 1,
              "userid": "rdnet0001690",
              "att_id": "1",
              "email": "test@example.com",
              "att_date": "2026-08-01",
              "reason": "Forgot to clock out",
              "status": "Pending",
              "created_at": "2026-08-01 10:00:00",
              "updated_at": "2026-08-01 10:00:00"
            }
          ],
          "message": "Regularization requests loaded"
        });
      }
      if (path.contains('/get-resign')) {
        return jsonEncode({
          "success": true,
          "status_code": 200,
          "data": [],
          "message": "Resignations loaded"
        });
      }
      if (path.contains('/get-reimbursement')) {
        return jsonEncode({
          "success": true,
          "status_code": 200,
          "data": [
            {
              "id": 1,
              "userid": "rdnet0001690",
              "email": "test@example.com",
              "upi_id": "test@upi",
              "expense_date": "2026-08-01",
              "expense_item": "Office Supplies",
              "expense_cost": "15.00",
              "quantity": "2",
              "sum": "30.00",
              "receipt": null,
              "total_amt": "30.00",
              "ref_no": "REF-12345",
              "status": "Pending",
              "label": "Supplies",
              "created_at": "2026-08-01 12:00:00",
              "updated_at": "2026-08-01 12:00:00"
            }
          ],
          "message": "Reimbursement claims loaded"
        });
      }
    }

    // Default generic fallback
    return jsonEncode({
      "success": true,
      "status_code": 200,
      "data": [],
      "message": "Mock success response"
    });
  }
}
