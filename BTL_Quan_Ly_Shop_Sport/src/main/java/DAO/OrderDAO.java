package DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import model.Order;
import model.OrderDetail;
import model.User;

public class OrderDAO {
    
    /**
     * Phương thức 1: Lấy tất cả đơn hàng theo MaNguoiDung (Email).
     */
    public List<Order> getAllOrdersByUser(String userEmail) {
        List<Order> orders = new ArrayList<>();
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        
        // Sắp xếp theo ngày đặt hàng mới nhất
        String query = "SELECT * FROM tblDonHang WHERE MaNguoiDung = ? ORDER BY NgayDatHang DESC";
        
        try {
            conn = DBConnection.getConnection(); 
            ps = conn.prepareStatement(query);
            ps.setString(1, userEmail);
            rs = ps.executeQuery();
            
            while (rs.next()) {
                Order order = new Order();
                order.setMaDonHang(rs.getInt("MaDonHang"));
                // ĐÃ SỬA: Sử dụng setEmailNguoiDung để đồng bộ với model của bạn
                order.setEmailNguoiDung(rs.getString("MaNguoiDung")); 
                order.setNgayDatHang(rs.getTimestamp("NgayDatHang"));
                order.setTongTien(rs.getDouble("TongTien"));
                order.setTrangThai(rs.getString("TrangThai"));
                order.setTenNguoiNhan(rs.getString("TenNguoiNhan"));
                order.setSoDienThoai(rs.getString("SDTNguoiNhan"));
                order.setDiaChiGiaoHang(rs.getString("DiaChiGiaoHang"));
                order.setPhuongThucThanhToan(rs.getString("PhuongThucTT"));
                order.setGhiChu(rs.getString("GhiChu"));
                
                orders.add(order);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try { if (rs != null) rs.close(); } catch (SQLException e) {}
            try { if (ps != null) ps.close(); } catch (SQLException e) {}
            try { if (conn != null) conn.close(); } catch (SQLException e) {}
        }
        return orders;
    }
    
    /**
     * Phương thức 2: Lấy chi tiết đơn hàng theo MaDonHang.
     */
    public List<OrderDetail> getOrderDetailsByOrderId(int maDonHang) {
        List<OrderDetail> details = new ArrayList<>();
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        
        String query = "SELECT ctdh.*, sp.TenSanPham "
                     + "FROM tblChiTietDonHang ctdh "
                     + "JOIN tblSanPham sp ON ctdh.MaSanPham = sp.MaSanPham "
                     + "WHERE ctdh.MaDonHang = ?";
        
        try {
            conn = DBConnection.getConnection();
            ps = conn.prepareStatement(query);
            ps.setInt(1, maDonHang);
            rs = ps.executeQuery();
            
            while (rs.next()) {
                OrderDetail detail = new OrderDetail();
                detail.setMaChiTiet(rs.getInt("MaChiTiet"));
                detail.setMaDonHang(rs.getInt("MaDonHang"));
                detail.setMaSanPham(rs.getString("MaSanPham"));
                detail.setTenSanPham(rs.getString("TenSanPham")); 
                detail.setGiaBan(rs.getDouble("GiaBan"));
                detail.setSoLuong(rs.getInt("SoLuong"));
                detail.setThanhTien(rs.getDouble("ThanhTien"));
                
                details.add(detail);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try { if (rs != null) rs.close(); } catch (SQLException e) {}
            try { if (ps != null) ps.close(); } catch (SQLException e) {}
            try { if (conn != null) conn.close(); } catch (SQLException e) {}
        }
        return details;
    }
    
    /* Phương thức 3: Lấy thông tin Header đơn hàng theo ID và Email (kiểm tra quyền).  */
    public Order getOrderHeaderById(int maDonHang, String userEmail) {
        Order order = null;
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        
        String query = "SELECT * FROM tblDonHang WHERE MaDonHang = ? AND MaNguoiDung = ?";
        
        try {
            conn = DBConnection.getConnection();
            ps = conn.prepareStatement(query);
            ps.setInt(1, maDonHang);
            ps.setString(2, userEmail);
            rs = ps.executeQuery();
            
            if (rs.next()) {
                order = new Order();
                order.setMaDonHang(rs.getInt("MaDonHang"));
                // ĐÃ SỬA: Sử dụng setEmailNguoiDung để đồng bộ với model của bạn
                order.setEmailNguoiDung(rs.getString("MaNguoiDung"));
                order.setNgayDatHang(rs.getTimestamp("NgayDatHang"));
                order.setTongTien(rs.getDouble("TongTien"));
                order.setTrangThai(rs.getString("TrangThai"));
                order.setTenNguoiNhan(rs.getString("TenNguoiNhan"));
                order.setSoDienThoai(rs.getString("SDTNguoiNhan"));
                order.setDiaChiGiaoHang(rs.getString("DiaChiGiaoHang"));
                order.setPhuongThucThanhToan(rs.getString("PhuongThucTT"));
                order.setGhiChu(rs.getString("GhiChu"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try { if (rs != null) rs.close(); } catch (SQLException e) {}
            try { if (ps != null) ps.close(); } catch (SQLException e) {}
            try { if (conn != null) conn.close(); } catch (SQLException e) {}
        }
        return order;
    }
    
    // --- PHƯƠNG THỨC MỚI: LƯU ĐƠN HÀNG KHI THANH TOÁN ---
    public boolean saveOrder(Order orderHeader, List<OrderDetail> orderDetails) {
        Connection conn = null;
        PreparedStatement psOrder = null;
        PreparedStatement psDetail = null;
        ResultSet rs = null;
        boolean success = false;

        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false); // Bắt đầu Transaction

            // 1. CHÈN ORDER HEADER (Lấy MaDonHang tự động)
            String sqlInsertOrder = "INSERT INTO tblDonHang (MaNguoiDung, NgayDatHang, TongTien, TenNguoiNhan, SDTNguoiNhan, DiaChiGiaoHang, PhuongThucTT, GhiChu, TrangThai) VALUES (?, NOW(), ?, ?, ?, ?, ?, ?, 'PENDING')";
            psOrder = conn.prepareStatement(sqlInsertOrder, Statement.RETURN_GENERATED_KEYS);
            
            // Tham số cho Order Header
            // Giả sử: orderHeader.getMaNguoiDung() trả về email người dùng
            psOrder.setString(1, orderHeader.getEmailNguoiDung()); 
            psOrder.setDouble(2, orderHeader.getTongTien());
            psOrder.setString(3, orderHeader.getTenNguoiNhan());
            psOrder.setString(4, orderHeader.getSoDienThoai());
            psOrder.setString(5, orderHeader.getDiaChiGiaoHang());
            psOrder.setString(6, orderHeader.getPhuongThucThanhToan());
            psOrder.setString(7, orderHeader.getGhiChu());
            
            int affectedRows = psOrder.executeUpdate();

            if (affectedRows == 0) {
                conn.rollback();
                return false;
            }

            // Lấy ID tự sinh của đơn hàng (MaDonHang)
            int maDonHang = -1;
            rs = psOrder.getGeneratedKeys();
            if (rs.next()) {
                maDonHang = rs.getInt(1);
            } else {
                conn.rollback();
                return false;
            }
            
            // 2. CHÈN ORDER DETAILS
            String sqlInsertDetail = "INSERT INTO tblChiTietDonHang (MaDonHang, MaSanPham, TenSanPham, SoLuong, GiaBan, ThanhTien) VALUES (?, ?, ?, ?, ?, ?)";
            psDetail = conn.prepareStatement(sqlInsertDetail);

            for (OrderDetail detail : orderDetails) {
                psDetail.setInt(1, maDonHang);
                psDetail.setString(2, detail.getMaSanPham());
                psDetail.setString(3, detail.getTenSanPham()); 
                psDetail.setInt(4, detail.getSoLuong());
                psDetail.setDouble(5, detail.getGiaBan());
                psDetail.setDouble(6, detail.getThanhTien());
                psDetail.addBatch();
            }

            int[] detailResult = psDetail.executeBatch();
            
            // Kiểm tra số lượng chi tiết được insert có khớp không
            if (detailResult.length == orderDetails.size()) {
                conn.commit(); 
                success = true;
            } else {
                conn.rollback(); 
            }

        } catch (SQLException e) {
            e.printStackTrace();
            if (conn != null) {
                try {
                    conn.rollback();
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
        } finally {
            try { if (rs != null) rs.close(); } catch (SQLException e) {}
            try { if (psOrder != null) psOrder.close(); } catch (SQLException e) {}
            try { if (psDetail != null) psDetail.close(); } catch (SQLException e) {}
            try { if (conn != null) conn.close(); } catch (SQLException e) {}
        }
        return success;
    }
}