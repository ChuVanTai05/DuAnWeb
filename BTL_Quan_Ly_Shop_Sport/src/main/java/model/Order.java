package model;

import java.sql.Timestamp;
import java.util.List;

/**
 * Lớp Model đại diện cho một Đơn Hàng (Order).
 * Ánh xạ trực tiếp với các cột trong bảng tblDonHang trong CSDL.
 */
public class Order {
    
    // Các trường tương ứng với cột trong tblDonHang
    private int maDonHang;             // MaDonHang
    private String emailNguoiDung;     // MaNguoiDung
    private String tenNguoiNhan;       // TenNguoiNhan
    private String soDienThoai;        // SDTNguoiNhan
    private String diaChiGiaoHang;     // DiaChiGiaoHang
    private String phuongThucThanhToan;// PhuongThucTT
    private double tongTien;           // TongTien
    private Timestamp ngayDatHang;     // NgayDatHang
    private String trangThai;          // TrangThai
    private String ghiChu;             // GhiChu
    
    // Dùng cho logic nghiệp vụ (không phải cột trong tblDonHang)
    private List<CartItem> danhSachSanPham; 

    // Constructor mặc định
    public Order() {
    }

    /**
     * Constructor đầy đủ dùng khi TẢI dữ liệu từ CSDL
     */
    public Order(int maDonHang, String emailNguoiDung, String tenNguoiNhan, String soDienThoai, 
                 String diaChiGiaoHang, String phuongThucThanhToan, double tongTien, 
                 Timestamp ngayDatHang, String trangThai, String ghiChu) {
        this.maDonHang = maDonHang;
        this.emailNguoiDung = emailNguoiDung;
        this.tenNguoiNhan = tenNguoiNhan;
        this.soDienThoai = soDienThoai;
        this.diaChiGiaoHang = diaChiGiaoHang;
        this.phuongThucThanhToan = phuongThucThanhToan;
        this.tongTien = tongTien;
        this.ngayDatHang = ngayDatHang;
        this.trangThai = trangThai;
        this.ghiChu = ghiChu;
    }
    
    // Constructor cho việc tạo đơn hàng mới (simplified)
    public Order(String emailNguoiDung, String tenNguoiNhan, String soDienThoai, 
                 String diaChiGiaoHang, String phuongThucThanhToan, double tongTien, 
                 String ghiChu, List<CartItem> danhSachSanPham) {
        this.emailNguoiDung = emailNguoiDung;
        this.tenNguoiNhan = tenNguoiNhan;
        this.soDienThoai = soDienThoai;
        this.diaChiGiaoHang = diaChiGiaoHang;
        this.phuongThucThanhToan = phuongThucThanhToan;
        this.tongTien = tongTien;
        this.ghiChu = ghiChu;
        this.danhSachSanPham = danhSachSanPham;
        this.trangThai = "PENDING"; 
    }

    // ===================================
    // Getters và Setters
    // ===================================

    public int getMaDonHang() {
        return maDonHang;
    }

    public void setMaDonHang(int maDonHang) {
        this.maDonHang = maDonHang;
    }

    public String getEmailNguoiDung() {
        return emailNguoiDung;
    }

    public void setEmailNguoiDung(String emailNguoiDung) {
        this.emailNguoiDung = emailNguoiDung;
    }

    public String getTenNguoiNhan() {
        return tenNguoiNhan;
    }

    public void setTenNguoiNhan(String tenNguoiNhan) {
        this.tenNguoiNhan = tenNguoiNhan;
    }

    public String getSoDienThoai() {
        return soDienThoai;
    }

    public void setSoDienThoai(String soDienThoai) {
        this.soDienThoai = soDienThoai;
    }

    public String getDiaChiGiaoHang() {
        return diaChiGiaoHang;
    }

    public void setDiaChiGiaoHang(String diaChiGiaoHang) {
        this.diaChiGiaoHang = diaChiGiaoHang;
    }
    
    public String getPhuongThucThanhToan() {
        return phuongThucThanhToan;
    }

    public void setPhuongThucThanhToan(String phuongThucThanhToan) {
        this.phuongThucThanhToan = phuongThucThanhToan;
    }

    public double getTongTien() {
        return tongTien;
    }

    public void setTongTien(double tongTien) {
        this.tongTien = tongTien;
    }

    public Timestamp getNgayDatHang() {
        return ngayDatHang;
    }

    public void setNgayDatHang(Timestamp ngayDatHang) {
        this.ngayDatHang = ngayDatHang;
    }

    public String getTrangThai() {
        return trangThai;
    }

    public void setTrangThai(String trangThai) {
        this.trangThai = trangThai;
    }
    
    public String getGhiChu() {
        return ghiChu;
    }

    public void setGhiChu(String ghiChu) {
        this.ghiChu = ghiChu;
    }
    
    public List<CartItem> getDanhSachSanPham() {
        return danhSachSanPham;
    }

    public void setDanhSachSanPham(List<CartItem> danhSachSanPham) {
        this.danhSachSanPham = danhSachSanPham;
    }
}