package model;

public class Sanpham {
    private String maSP;
    private String tenSP;
    private int soluong;
    private double gia;
    private String chitiet;
    private String anh;

    public Sanpham() {}

    public Sanpham(String maSP, String tenSP, int soluong, double gia, String chitiet, String anh) {
        this.maSP = maSP;
        this.tenSP = tenSP;
        this.soluong = soluong;
        this.gia = gia;
        this.chitiet = chitiet;
        this.anh = anh;
    }

	public String getMaSP() {
		return maSP;
	}

	public void setMaSP(String maSP) {
		this.maSP = maSP;
	}

	public String getTenSP() {
		return tenSP;
	}

	public void setTenSP(String tenSP) {
		this.tenSP = tenSP;
	}

	public int getSoluong() {
		return soluong;
	}

	public void setSoluong(int soluong) {
		this.soluong = soluong;
	}

	public double getGia() {
		return gia;
	}

	public void setGia(double gia) {
		this.gia = gia;
	}

	public String getChitiet() {
		return chitiet;
	}

	public void setChitiet(String chitiet) {
		this.chitiet = chitiet;
	}

	public String getAnh() {
		return anh;
	}

	public void setAnh(String anh) {
		this.anh = anh;
	}

   
}
