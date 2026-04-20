CREATE DATABASE Session05_btvn04;
USE Session05_btvn04;
/*
	- so sánh 2 giải pháp 
    Giải pháp 1 : sử dụng = kết hợp với logic OR. 
		- code dài lặp đi lặp lại, nếu nhiều điều kiện viết mỏi tay, hiệu năm kém
	Giải pháp 2: Sử dụng toán tử tập hợp IN (...). 
		- Ngắn gọn, dễ đọc, thêm phần tử dễ, tối ưu xử lý tốtable
	=> giải pháp tốt nhất là giải pháp 2
    -  Trả lời câu hỏi: Nếu hệ thống mạng chập chờn gửi xuống một mảng rỗng (không có nguyên nhân nào), 
		bạn sẽ dùng logic code Backend chặn như thế nào để câu lệnh SQL không bị lỗi Syntax?
	 đáp án: 
		- if (!list_reason || list_reason.length === 0) {
				return [];
		}
    
*/
-- giải pháp 1: So sánh từng giá trị một
SELECT *
FROM Orders
WHERE Reason = 'KHACH_HUY' OR 
	Reason = 'QUAN_DONG_CUA' OR 
    Reason = 'KHONG_CO_TAI_XE' OR
    Reason = 'BOM_HANG';
-- giải pháp 2: Coi danh sách như 1 tập hợp (giải pháp tốt)
SELECT *
FROM Orders
WHERE Reason IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');



