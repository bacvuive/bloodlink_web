# BloodLink – Complete (SQL Server)
- Đăng ký/Đăng nhập (BCrypt) + lấy donor_id từ session (`((User)session.getAttribute("authUser")).getId()`)
- Matching theo nhóm máu + vị trí (SQL Server GEOGRAPHY, fallback Haversine)
- Phân quyền Admin/Hospital/Donor (AuthFilter)
- Giao diện Bootstrap 5
- Email (SendGrid) / SMS (Twilio) khi tạo ca khẩn
- Service layer + DTO + Bean Validation

## Cấu hình ENV
JDBC_URL=jdbc:sqlserver://localhost:1433;databaseName=bloodlink;encrypt=false
JDBC_USER=sa
JDBC_PASS=YourStrong!Passw0rd
JDBC_DRIVER=com.microsoft.sqlserver.jdbc.SQLServerDriver
SENDGRID_API_KEY=...
ALERT_FROM_EMAIL=no-reply@bloodlink.local
TWILIO_ACCOUNT_SID=...
TWILIO_AUTH_TOKEN=...
TWILIO_FROM=+1xxxxxxxxxx

## Build & Deploy
mvn -U clean package
Triển khai target/bloodlink-1.0.0.war lên Tomcat 10.1+

## Lưu ý
- Schema phải khớp T-SQL bạn đã tạo (hbm2ddl=validate).
- Nếu SQL Server chưa có GEOGRAPHY, service sẽ tự fallback sang Haversine.
