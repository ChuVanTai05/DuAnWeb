package DAO;

import java.sql.*;
import java.util.*;
import model.Sanpham;

public class SanphamDAO {

    // Hàm khởi tạo DAO (kết nối CSDL)
    public SanphamDAO() {
        try {
            DBConnection db = new DBConnection();
            db.getConnection(); // Kiểm tra kết nối
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    // LẤY TOÀN BỘ SẢN PHẨM TỪ BẢNG tblsanpham
    public List<Sanpham> getAll() {
        List<Sanpham> list = new ArrayList<>();
        String sql = "SELECT * FROM tblsanpham";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            // Duyệt qua từng dòng kết quả trong bảng
            while (rs.next()) {
                Sanpham sp = new Sanpham(
                    rs.getString("maSP"),    // Lấy mã sản phẩm
                    rs.getString("tenSP"),   // Lấy tên sản phẩm
                    rs.getInt("soluong"),    // Lấy số lượng
                    rs.getDouble("gia"),     // Lấy giá
                    rs.getString("chitiet"), // Lấy chi tiết mô tả
                    rs.getString("anh")      // Lấy đường dẫn ảnh
                );
                list.add(sp); // Thêm vào danh sách
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list; // Trả về danh sách sản phẩm
    }

    // ✅ THÊM SẢN PHẨM MỚI
    public boolean insert(Sanpham sp) {
        String sql = "INSERT INTO tblsanpham(maSP, tenSP, soluong, gia, chitiet, anh) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, sp.getMaSP());
            ps.setString(2, sp.getTenSP());
            ps.setInt(3, sp.getSoluong());
            ps.setDouble(4, sp.getGia());
            ps.setString(5, sp.getChitiet());
            ps.setString(6, sp.getAnh());

            // Trả về true nếu thêm thành công
            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // CẬP NHẬT SẢN PHẨM
    public boolean update(Sanpham sp) {
        String sql = "UPDATE tblsanpham SET tenSP=?, soluong=?, gia=?, chitiet=?, anh=? WHERE maSP=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, sp.getTenSP());
            ps.setInt(2, sp.getSoluong());
            ps.setDouble(3, sp.getGia());
            ps.setString(4, sp.getChitiet());
            ps.setString(5, sp.getAnh());
            ps.setString(6, sp.getMaSP());

            // Trả về true nếu cập nhật thành công
            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // XÓA SẢN PHẨM (xóa cả chi tiết liên quan)
    public boolean delete(String maSP) {
        // B1: Xóa trong bảng chi tiết đơn hàng trước
        String sqlChiTiet = "DELETE FROM tblchitietdonhang WHERE MaSanPham=?";
        // B2: Sau đó xóa trong bảng sản phẩm chính
        String sqlSanPham = "DELETE FROM tblsanpham WHERE maSP=?";

        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false); // Bắt đầu transaction (giao dịch)

            try (PreparedStatement ps1 = conn.prepareStatement(sqlChiTiet);
                 PreparedStatement ps2 = conn.prepareStatement(sqlSanPham)) {

                ps1.setString(1, maSP);
                ps1.executeUpdate(); // Xóa chi tiết

                ps2.setString(1, maSP);
                ps2.executeUpdate(); // Xóa sản phẩm chính

                conn.commit(); // Lưu thay đổi nếu thành công
                return true;

            } catch (SQLException e) {
                conn.rollback(); // Hoàn tác nếu lỗi
                e.printStackTrace();
                return false;
            }

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
