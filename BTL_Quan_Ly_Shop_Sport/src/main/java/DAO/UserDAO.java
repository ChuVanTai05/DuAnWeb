package DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import model.User;


public class UserDAO {
	private Connection connection;
	
	public UserDAO() {
		try {
			DBConnection db = new DBConnection(); 
            connection = db.getConnection();      
		}catch(SQLException e) {
			e.printStackTrace();
		}
	}

	public boolean register(User user) {
		String sql = "INSERT INTO tbluser(fullname,email,password) VALUES (?,?,?)";
		try(PreparedStatement ps = connection.prepareStatement(sql)){
			ps.setString(1, user.getFullname());
			ps.setString(2, user.getEmail());
			ps.setString(3, user.getPassword());
			
			int rowInserted = ps.executeUpdate();
			return rowInserted > 0;
			
		} catch (Exception e) {
			// TODO: handle exception
		}
		return false;
	}
	
	public User login(String email, String password) { 
	    String sql = "SELECT * FROM tbluser WHERE email = ? AND password = ?";
	    try (PreparedStatement ps = connection.prepareStatement(sql)) {
	        ps.setString(1, email);
	        ps.setString(2, password);

	        ResultSet rs = ps.executeQuery();
	        if (rs.next()) {
	            // Nếu có người dùng, trả về đối tượng User
	            User user = new User();
	            user.setFullname(rs.getString("fullname"));
	            user.setEmail(rs.getString("email"));
	            user.setPassword(rs.getString("password"));
	            user.setRole(rs.getInt("role"));
	            return user;
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return null; // Không tìm thấy user
	}
	
	// ================== KIỂM TRA EMAIL TỒN TẠI ==================
    public boolean isEmailExists(String email) {
        String sql = "SELECT 1 FROM tbluser WHERE email = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();
            return rs.next(); // Có kết quả => email tồn tại
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

	
}
