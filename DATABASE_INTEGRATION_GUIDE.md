# Hướng dẫn tích hợp Database Schema mới

## Tổng quan

Dự án Bloodlink đã được cập nhật để sử dụng database schema mới với đầy đủ các bảng và relationships. Schema này bao gồm:

### Các bảng chính:
- **hospitals** - Quản lý thông tin bệnh viện
- **users** - Người dùng hệ thống (Admin, Hospital, Donor)
- **donor_profile** - Thông tin chi tiết người hiến máu
- **appointments** - Lịch hẹn hiến máu
- **donations** - Lịch sử hiến máu
- **blood_inventory** - Kho máu của các bệnh viện
- **transfer_requests** - Yêu cầu chuyển máu giữa các bệnh viện
- **transfer_events** - Lịch sử các sự kiện chuyển máu
- **notifications** - Thông báo hệ thống
- **login_audit** - Lịch sử đăng nhập

## Các Entity Classes đã tạo

### 1. Model Classes
- `User.java` - Entity cho bảng users
- `Hospital.java` - Entity cho bảng hospitals
- `DonorProfile.java` - Entity cho bảng donor_profile
- `Appointment.java` - Entity cho bảng appointments
- `Donation.java` - Entity cho bảng donations
- `BloodInventory.java` - Entity cho bảng blood_inventory
- `TransferRequest.java` - Entity cho bảng transfer_requests
- `TransferEvent.java` - Entity cho bảng transfer_events
- `Notification.java` - Entity cho bảng notifications
- `LoginAudit.java` - Entity cho bảng login_audit

### 2. Enum Classes
- `BloodType.java` - Các nhóm máu (O+, O-, A+, A-, B+, B-, AB+, AB-)
- `ApptStatus.java` - Trạng thái lịch hẹn
- `TestResult.java` - Kết quả xét nghiệm máu
- `TransferStatus.java` - Trạng thái yêu cầu chuyển máu
- `TransferAction.java` - Hành động trong quá trình chuyển máu
- `NotificationType.java` - Loại thông báo

## Các DAO Classes

### 1. UserDAO
- `findByEmail()` - Tìm user theo email
- `save()` - Lưu user
- `markLoginFailure()` - Đánh dấu đăng nhập thất bại
- `markLoginSuccess()` - Đánh dấu đăng nhập thành công

### 2. HospitalDAO
- `findAll()` - Lấy tất cả bệnh viện
- `findById()` - Tìm bệnh viện theo ID
- `findByCode()` - Tìm bệnh viện theo mã
- `save()` - Lưu bệnh viện
- `delete()` - Xóa bệnh viện

### 3. DonorProfileDAO
- `findById()` - Tìm profile theo user ID
- `save()` - Lưu profile
- `findByBloodType()` - Tìm theo nhóm máu
- `findAll()` - Lấy tất cả profiles

### 4. AppointmentDAO
- `findByDonorId()` - Lịch hẹn của donor
- `findByHospitalId()` - Lịch hẹn tại bệnh viện
- `findByStatus()` - Lịch hẹn theo trạng thái
- `findUpcomingAppointments()` - Lịch hẹn sắp tới

### 5. DonationDAO
- `findByDonorId()` - Lịch sử hiến máu của donor
- `findByHospitalId()` - Hiến máu tại bệnh viện
- `findByBloodType()` - Hiến máu theo nhóm máu
- `findByTestResult()` - Hiến máu theo kết quả xét nghiệm

### 6. BloodInventoryDAO
- `findByHospitalId()` - Kho máu của bệnh viện
- `findByBloodType()` - Kho máu theo nhóm máu
- `findLowStock()` - Kho máu thiếu
- `addToInventory()` - Thêm vào kho
- `removeFromInventory()` - Trừ khỏi kho

### 7. TransferRequestDAO
- `findByFromHospitalId()` - Yêu cầu từ bệnh viện
- `findByToHospitalId()` - Yêu cầu đến bệnh viện
- `findByStatus()` - Yêu cầu theo trạng thái
- `findPendingRequests()` - Yêu cầu chờ xử lý

## Các Service Classes

### 1. AppointmentService
- `createAppointment()` - Tạo lịch hẹn mới
- `updateAppointment()` - Cập nhật lịch hẹn
- `cancelAppointment()` - Hủy lịch hẹn
- `completeAppointment()` - Hoàn thành lịch hẹn
- `getAppointmentsByDonor()` - Lịch hẹn của donor
- `getAppointmentsByHospital()` - Lịch hẹn tại bệnh viện

### 2. DonationService
- `createDonation()` - Tạo bản ghi hiến máu
- `updateTestResult()` - Cập nhật kết quả xét nghiệm
- `getDonationsByDonor()` - Lịch sử hiến máu của donor
- `getPendingTestDonations()` - Hiến máu chờ xét nghiệm

### 3. BloodInventoryService
- `getHospitalInventory()` - Kho máu của bệnh viện
- `getLowStockInventories()` - Kho máu thiếu
- `addToInventory()` - Thêm vào kho
- `removeFromInventory()` - Trừ khỏi kho
- `updateInventory()` - Cập nhật kho

### 4. TransferRequestService
- `createTransferRequest()` - Tạo yêu cầu chuyển máu
- `acceptRequest()` - Chấp nhận yêu cầu
- `rejectRequest()` - Từ chối yêu cầu
- `cancelRequest()` - Hủy yêu cầu
- `getPendingRequests()` - Yêu cầu chờ xử lý

## API Endpoints

### 1. AppointmentServlet (`/api/appointments`)
- `GET /api/appointments?action=donor&donorId={id}` - Lịch hẹn của donor
- `GET /api/appointments?action=hospital&hospitalId={id}` - Lịch hẹn tại bệnh viện
- `GET /api/appointments?action=upcoming` - Lịch hẹn sắp tới
- `POST /api/appointments` - Tạo lịch hẹn mới
- `PUT /api/appointments?id={id}&action=cancel` - Hủy lịch hẹn
- `PUT /api/appointments?id={id}&action=complete` - Hoàn thành lịch hẹn

### 2. BloodInventoryServlet (`/api/blood-inventory`)
- `GET /api/blood-inventory?action=hospital&hospitalId={id}` - Kho máu bệnh viện
- `GET /api/blood-inventory?action=low-stock&threshold={number}` - Kho máu thiếu
- `GET /api/blood-inventory?action=available&bloodType={type}` - Kho máu có sẵn
- `POST /api/blood-inventory?action=add` - Thêm vào kho
- `POST /api/blood-inventory?action=remove` - Trừ khỏi kho

### 3. TransferRequestServlet (`/api/transfer-requests`)
- `GET /api/transfer-requests?action=from-hospital&hospitalId={id}` - Yêu cầu từ bệnh viện
- `GET /api/transfer-requests?action=to-hospital&hospitalId={id}` - Yêu cầu đến bệnh viện
- `GET /api/transfer-requests?action=pending` - Yêu cầu chờ xử lý
- `POST /api/transfer-requests?action=create` - Tạo yêu cầu mới
- `POST /api/transfer-requests?action=accept` - Chấp nhận yêu cầu
- `POST /api/transfer-requests?action=reject` - Từ chối yêu cầu

## Cách sử dụng

### 1. Khởi tạo Database
```sql
-- Chạy script SQL trong file database schema
-- Tạo database và các bảng
-- Insert dữ liệu mẫu
```

### 2. Cập nhật persistence.xml
File `persistence.xml` đã được cập nhật để include tất cả entity classes mới.

### 3. Sử dụng trong code
```java
// Tạo appointment mới
AppointmentService appointmentService = new AppointmentService();
AppointmentDTO dto = new AppointmentDTO();
dto.setDonorId(1L);
dto.setHospitalId(1L);
dto.setScheduledAt(LocalDateTime.now().plusDays(1));
AppointmentDTO created = appointmentService.createAppointment(dto);

// Kiểm tra kho máu
BloodInventoryService inventoryService = new BloodInventoryService();
List<BloodInventoryDTO> inventory = inventoryService.getHospitalInventory(1L);

// Tạo yêu cầu chuyển máu
TransferRequestService transferService = new TransferRequestService();
TransferRequestDTO request = new TransferRequestDTO();
request.setFromHospitalId(1L);
request.setBloodType("O+");
request.setVolumeMl(500);
request.setRequestedBy(1L);
TransferRequestDTO created = transferService.createTransferRequest(request);
```

## Lưu ý quan trọng

1. **Database Connection**: Đảm bảo cấu hình database connection trong `persistence.xml` đúng
2. **Transaction Management**: Tất cả các DAO đều có transaction management
3. **Error Handling**: Các service classes có error handling cơ bản
4. **Relationships**: Các entity có relationships đầy đủ theo database schema
5. **Constraints**: Tất cả database constraints được implement trong entities

## Các tính năng nâng cao

### 1. Trigger tự động
- Khi donation có test_result = 'PASS', tự động cộng vào blood_inventory
- Stored procedure để hoàn tất transfer request

### 2. Audit Trail
- Login audit để track đăng nhập
- Transfer events để track lịch sử chuyển máu

### 3. Notifications
- Hệ thống thông báo cho các sự kiện quan trọng
- Low stock alerts

Schema này cung cấp một foundation mạnh mẽ cho hệ thống quản lý máu với đầy đủ tính năng từ cơ bản đến nâng cao.
