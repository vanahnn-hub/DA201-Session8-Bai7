CREATE TABLE ChiTietDonHang (
    ma_chi_tiet INT,
    ma_don_hang INT,
    ten_san_pham VARCHAR(100),
    so_luong INT,
    don_gia DECIMAL(10, 2),
    thanh_tien DECIMAL(10, 2)
);
INSERT INTO ChiTietDonHang (ma_chi_tiet, ma_don_hang, ten_san_pham, so_luong, don_gia, thanh_tien) VALUES
(1, 1001, 'Cà Phê Sữa', 2, 29000.00, 58000.00),
(2, 1001, 'Bạc Xỉu', 1, 35000.00, 35000.00),
(3, 1002, 'Trà Đào Cam Sả', 1, 45000.00, 45000.00),
(4, 1003, 'Cà Phê Sữa', 1, 29000.00, 29000.00),
(5, 1004, 'Trà Sữa Trân Châu Đường Đen', 2, 55000.00, 110000.00),
(6, 1005, 'Bạc Xỉu', 1, 35000.00, 35000.00),
(7, 1006, 'Cà Phê Sữa', 3, 29000.00, 87000.00),
(8, 1006, 'Trà Chanh Gừng Mật Ong', 1, 42000.00, 42000.00),
(9, 1007, 'Trà Đào Cam Sả', 2, 45000.00, 90000.00),
(10, 1008, 'Trà Sữa Trân Châu Đường Đen', 1, 55000.00, 55000.00),
(11, 1009, 'Cà Phê Sữa', 1, 29000.00, 29000.00),
(12, 1010, 'Trà Chanh Gừng Mật Ong', 1, 42000.00, 42000.00);
-- 1. Xây dựng Báo cáo Hiệu suất Sản phẩm
	select ten_san_pham, sum(so_luong) as tong_so_ly_ban, sum(thanh_tien) as tong_doanh_thu, count(distinct ma_don_hang) as so_don_hang_chua_sp
    from ChiTietDonHang
    group by ten_san_pham
    order by tong_doanh_thu DESC;
-- 2. Phân tích và Đề xuất Chiến lược
/*
1. Phân loại sản phẩm - Lý luận
A. SẢN PHẨM "NGÔI SAO" (hiệu suất tốt nhất)
   1. Cà Phê Sữa
      - Doanh thu cao nhất: 203.000
      - Số ly bán lớn nhất: 7 ly
      - Phổ biến nhất: xuất hiện trong 4 đơn hàng
   2. Trà Sữa Trân Châu Đường Đen
      - Doanh thu đứng thứ 2: 165.000
      - Số ly bán cao (3 ly)
      - Nằm trong 2 đơn hàng
→ Lý do xếp “ngôi sao”: doanh thu + mức độ phổ biến đều nổi bật so với sản phẩm khác.
B. SẢN PHẨM "CẦN XEM XÉT" (hiệu suất thấp nhất)
   1. Bạc Xỉu
      - Chỉ bán được 2 ly
      - Doanh thu thấp: 70.000
      - Không có đơn hàng lớn
   2. Trà Đào Cam Sả (hoặc Trà Chanh Gừng Mật Ong — tùy góc nhìn)
      - Dù doanh thu tạm ổn nhưng mức độ phổ biến thấp (chỉ 2 đơn hàng)
→ Lý do xếp “cần xem xét”: số ly và doanh thu thấp, khả năng được lựa chọn không nhiều.
2. Đề xuất chiến lược
A. Chiến lược cho sản phẩm “NGÔI SAO”
   → Chọn: Cà Phê Sữa
   Đề xuất khuyến mãi:
   - Tạo combo “Cà Phê Sữa + Bạc Xỉu” giảm 10% để tăng cross-selling.
   - Hoặc khuyến mãi “Mua 2 ly giảm 5.000đ” nhằm đẩy doanh số theo nhóm.
B. Chiến lược cho sản phẩm “CẦN XEM XÉT”
   → Chọn: Bạc Xỉu
   Hành động đề xuất:
   - Giảm giá dùng thử 20% trong tuần đầu tháng tới.
   - Hoặc điều chỉnh công thức (tăng độ béo, giảm độ ngọt) dựa trên phản hồi khách hàng.
   - Nếu sau 2 tháng vẫn không cải thiện → xem xét loại khỏi menu.
*/