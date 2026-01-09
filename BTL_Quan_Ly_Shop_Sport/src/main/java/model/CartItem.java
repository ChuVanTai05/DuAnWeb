package model;

import java.io.Serializable;

// Đảm bảo triển khai Serializable nếu bạn lưu nó trong Session
public class CartItem implements Serializable {
    private static final long serialVersionUID = 1L;
    
    // Giả định các thuộc tính cơ bản của Sanpham mà trang chi tiết sản phẩm truyền đi
    private String maSanPham;
    private String tenSanPham;
    private double gia;
    private int soLuong;
    private String anh;
    
    // Bạn có thể thêm các thuộc tính khác như String hinhAnh, String kichCo, ...

    // Constructor
    public CartItem(String maSanPham, String tenSanPham, double gia, int soLuong, String anh) {
        this.maSanPham = maSanPham;
        this.tenSanPham = tenSanPham;
        this.gia = gia;
        this.soLuong = soLuong;
        this.anh =anh;
    }

    public String getAnh() {
		return anh;
	}

	public void setAnh(String anh) {
		this.anh = anh;
	}

	// Getters
    public String getMaSanPham() {
        return maSanPham;
    }

    public String getTenSanPham() {
        return tenSanPham;
    }

    public double getGia() {
        return gia;
    }

    public int getSoLuong() {
        return soLuong;
    }

    // Setter (chỉ cần thiết cho soLuong nếu muốn cập nhật)
    public void setSoLuong(int soLuong) {
        this.soLuong = soLuong;
    }
    
    // Phương thức tiện ích để tăng số lượng
    public void tangSoLuong(int quantity) {
        this.soLuong += quantity;
    }
}