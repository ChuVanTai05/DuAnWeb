package model;

/**
 * Lớp Model đại diện cho một Chi tiết Đơn Hàng (OrderDetail).
 * Ánh xạ trực tiếp với các cột trong bảng tblChiTietDonHang.
 */
public class OrderDetail {
    
    // Các trường tương ứng với cột trong tblChiTietDonHang
    private int maChiTiet;         // MaChiTiet
    private int maDonHang;         // MaDonHang
    private String maSanPham;      // MaSanPham
    private String tenSanPham;     // TenSanPham
    private double giaBan;         // GiaBan (Giá tại thời điểm đặt hàng)
    private int soLuong;           // SoLuong
    private double thanhTien;      // ThanhTien

    // Constructor mặc định
    public OrderDetail() {
    }

    /**
     * Constructor đầy đủ dùng khi TẢI dữ liệu từ CSDL
     */
    public OrderDetail(int maChiTiet, int maDonHang, String maSanPham, String tenSanPham, 
                       double giaBan, int soLuong, double thanhTien) {
        this.maChiTiet = maChiTiet;
        this.maDonHang = maDonHang;
        this.maSanPham = maSanPham;
        this.tenSanPham = tenSanPham;
        this.giaBan = giaBan;
        this.soLuong = soLuong;
        this.thanhTien = thanhTien;
    }

    // Constructor dùng khi TẠO chi tiết đơn hàng mới (simplified)
    public OrderDetail(int maDonHang, String maSanPham, String tenSanPham, 
                       double giaBan, int soLuong, double thanhTien) {
        this.maDonHang = maDonHang;
        this.maSanPham = maSanPham;
        this.tenSanPham = tenSanPham;
        this.giaBan = giaBan;
        this.soLuong = soLuong;
        this.thanhTien = thanhTien;
    }
    
    // ===================================
    // Getters và Setters
    // ===================================

    public int getMaChiTiet() {
        return maChiTiet;
    }

    public void setMaChiTiet(int maChiTiet) {
        this.maChiTiet = maChiTiet;
    }

    public int getMaDonHang() {
        return maDonHang;
    }

    public void setMaDonHang(int maDonHang) {
        this.maDonHang = maDonHang;
    }

    public String getMaSanPham() {
        return maSanPham;
    }

    public void setMaSanPham(String maSanPham) {
        this.maSanPham = maSanPham;
    }

    public String getTenSanPham() {
        return tenSanPham;
    }

    public void setTenSanPham(String tenSanPham) {
        this.tenSanPham = tenSanPham;
    }

    public double getGiaBan() {
        return giaBan;
    }

    public void setGiaBan(double giaBan) {
        this.giaBan = giaBan;
    }

    public int getSoLuong() {
        return soLuong;
    }

    public void setSoLuong(int soLuong) {
        this.soLuong = soLuong;
    }

    public double getThanhTien() {
        return thanhTien;
    }

    public void setThanhTien(double thanhTien) {
        this.thanhTien = thanhTien;
    }
}