package model;

public class User {
	private String fullname;
	private String email;
	private String password;
	private String phone;    
	private String address;  
	private int role;
	
	public User() {
		
	}
	
	// Constructor với tất cả các trường (bao gồm phone, address)
	public User(String fullname, String email, String password, String phone, String address, int role) {
		this.fullname = fullname;
		this.email = email;
		this.password = password;
		this.phone = phone;
		this.address = address;
		this.role = role;
	}
	
	// Constructor cơ bản (Nếu bạn dùng để Đăng ký)
	public User(String fullname, String email, String password) {
		this.fullname = fullname;
		this.email = email;
		this.password = password;
		this.role = 0; // Gán mặc định là User thường
	}
    
    // Constructor (Giả định cho các trường cần thiết trong form Thanh toán/Đăng ký)
	public User(String fullname, String email, String password, String phone, String address) {
		this.fullname = fullname;
		this.email = email;
		this.password = password;
		this.phone = phone;
		this.address = address;
		this.role = 0;
	}

	// --- GETTERS & SETTERS HIỆN CÓ ---
	
	public String getFullname() {
		return fullname;
	}

	public void setFullname(String fullname) {
		this.fullname = fullname;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	// --- GETTERS & SETTERS MỚI (KHẮC PHỤC LỖI) ---
	
	public String getPhone() {
		return phone;
	}

	public void setPhone(String phone) {
		this.phone = phone;
	}

	public String getAddress() {
		return address;
	}

	public void setAddress(String address) {
		this.address = address;
	}

	// --- GETTER & SETTER ROLE ---
	
	public int getRole() {
		return role;
	}

	public void setRole(int role) {
		this.role = role;
	}
}