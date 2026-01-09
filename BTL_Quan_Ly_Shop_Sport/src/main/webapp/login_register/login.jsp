<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Giao diện Đăng nhập</title>
    <style type="text/css">
    body {
    font-family: Arial, sans-serif;
    background-color: #f0f0f0;
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 100vh;
    margin: 0;
}

.login-container {
    background-color: #ffffff;
    padding: 30px 40px;
    border-radius: 8px;
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
    width: 350px;
    text-align: center;
}

h1 {
    font-size: 24px;
    color: #333;
    margin-bottom: 5px;
}

/* Đã thêm phần này: Định dạng cho hình ảnh icon */
.icon-wrapper {
    margin: 20px 0 10px;
    display: flex;
    justify-content: center;
}

.user-image {
    width:120; /* Kích thước tương đương icon CSS trước đó */
    height: 120px;
    border-radius: 50%; /* Giúp hình ảnh tròn nếu cần */
    object-fit: cover; /* Đảm bảo hình ảnh vừa vặn và không bị méo */    
    padding: 10px; /* Thêm padding nếu icon bạn có viền xanh */
    box-sizing: border-box; /* Đảm bảo padding không làm tăng kích thước */
}

/* Phần CSS của icon người dùng cũ đã được loại bỏ (user-icon, user-icon::before, user-icon::after) */


.subtitle {
    font-size: 16px;
    color: #888;
    margin-bottom: 25px;
}

.input-group {
    margin-bottom: 15px;
}

.input-group input {
    width: 100%;
    padding: 12px 15px;
    border: 1px solid #ccc;
    border-radius: 4px;
    box-sizing: border-box;
    font-size: 16px;
    background-color: #f7f7f7;
    outline: none;
}

.input-group input:focus {
    border-color: #4A90E2;
}

.login-button {
    width: 100%;
    padding: 12px;
    background-color: #4A90E2;
    color: white;
    border: none;
    border-radius: 4px;
    font-size: 18px;
    cursor: pointer;
    margin-top: 5px;
    transition: background-color 0.3s;
}

.login-button:hover {
    background-color: #387ad1;
}

.options {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-top: 15px;
    font-size: 14px;
}

.remember-me {
    display: flex;
    align-items: center;
    color: #666;
}

.remember-me input[type="checkbox"] {
    margin-right: 5px;
    transform: scale(1.1);
}

.register-link {
    color: #4A90E2;
    text-decoration: none;
    transition: color 0.3s;
}

.register-link:hover {
    text-decoration: underline;
}
    </style>
</head>
<body>
    <div class="login-container">
        <h1>Đăng nhập</h1>

        <div class="icon-wrapper">
            <img src="../img/dangnhap.png" alt="User Icon" class="user-image">
        </div>
        
        <p class="subtitle">sign in</p>
        
        <form action="auth" method="post" onsubmit="return validateForm()">
		        <%
		    // Lấy cookie nếu có
		    String rememberedEmail = "";
		    String rememberedPassword = "";
		    Cookie[] cookies = request.getCookies();
		    if (cookies != null) {
		        for (Cookie c : cookies) {
		            if ("email".equals(c.getName())) rememberedEmail = c.getValue();
		            if ("password".equals(c.getName())) rememberedPassword = c.getValue();
				        }
				    }
				%>
        	<input type="hidden" name="action" value="login">
            <div class="input-group">
                <input type="email" id="email" name="email" placeholder="Email" value="<%= rememberedEmail %>" required>
            </div>
            <div class="input-group">
                <input type="password" id="password" name="password" placeholder="Password" value="<%= rememberedPassword %>" required>
            </div>
            
            <button type="submit" class="login-button">Đăng nhập</button>
            
            <div class="options">
                <label class="remember-me">
                    <input type="checkbox" name="remember" id="remember">
                    Nhớ mật khẩu
                </label>
                <a href="register.jsp" class="register-link">Đăng kí tài khoản</a>
            </div>
            <p style="color:green">${message}</p>
        </form>
    </div>
    <script type="text/javascript">
    	function validateForm(){
    		const email = document.getElementById("email").value.trim();
    	    const password = document.getElementById("password").value.trim();
    	    
    	 // 1️⃣ Kiểm tra rỗng
            if (email === "" || password === "") {
                alert("Vui lòng điền đầy đủ thông tin!");
                return false;
            }

            // 2️⃣ Kiểm tra định dạng email hợp lệ
            const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (!emailRegex.test(email)) {
                alert("Email không hợp lệ! Vui lòng nhập lại.");
                return false;
            }

            // 3️⃣ Kiểm tra độ dài mật khẩu
            if (password.length < 6 || password.length > 50) {
                alert("Mật khẩu phải từ 6 đến 50 ký tự!");
                return false;
            }

            // 4️⃣ Kiểm tra ký tự đặc biệt nguy hiểm
            const specialCharRegex = /[<>'";]/;
            if (specialCharRegex.test(password)) {
                alert("Mật khẩu không được chứa ký tự đặc biệt như <, >, ', \", ;");
                return false;
            }

            // ✅ Nếu qua tất cả kiểm tra
            return true;  
    	}
    </script>
</body>
</html>