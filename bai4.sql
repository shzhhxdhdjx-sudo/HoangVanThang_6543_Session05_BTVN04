-- Bảng so sánh:
-- Tiêu chí         |  Dùng OR                               |  Dùng IN
-- Code sạch        |  Dài dòng, khó đọc khi nhiều điều kiện |  Ngắn gọn, rõ ràng
-- Khả năng mở rộng |  Thêm 20 lý do → viết rất dài          |  Chỉ cần thêm vào list
-- Hiệu năng        |  Có thể kém hơn khi nhiều OR           |  Thường được tối ưu tốt hơn

-- chặn ở Backend : IF reasons IS NULL OR reasons.length == 0 THEN RETURN [] END IF
-- Câu SQL tối ưu:

SELECT order_id, customer_id, status, reason
FROM Orders
WHERE reason IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');