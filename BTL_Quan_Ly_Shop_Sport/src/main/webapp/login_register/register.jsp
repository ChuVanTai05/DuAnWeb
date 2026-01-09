<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<html>
<head>
<link rel="stylesheet" href="style.css">
<title>Đăng ký</title>
<style type="text/css">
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
</style>
</head>
<body>
  <div class="container">
    <h2>Đăng kí tài khoản</h2>
    <div class="icon-wrapper">
            <img src="../img/dangnhap.png" alt="User Icon" class="user-image">
        </div>
    <form action="auth" method="post" onsubmit="return validateRegister()">
      <input type="hidden" name="action" value="register">
      <input type="text" name="fullname" id="fullname" placeholder="Họ tên" required>
      <input type="email" name="email" id="email"  placeholder="Email" required>
      <input type="password" name="password" id="password" placeholder="Password" required>
      <input type="password" name="confirmPassword" id="confirmPassword" placeholder="Confirm Password" required>
      <button type="submit">Đăng kí</button>
      <a href="login.jsp">Về màn hình đăng nhập</a>
    </form>
    <p style="color:red">${error}</p>
  </div>
  <script>
function validateRegister() {
    // ✅ Lấy giá trị bằng getElementById
    const fullname = document.getElementById("fullname").value.trim();
    const email = document.getElementById("email").value.trim();
    const password = document.getElementById("password").value;
    const confirmPassword = document.getElementById("confirmPassword").value;

    // ✅ Kiểm tra các trường bắt buộc
    if (!fullname || !email || !password || !confirmPassword) {
        alert("Vui lòng điền đầy đủ thông tin!");
        return false;
    }
    
    // ✅ Kiểm tra họ tên: không chứa ký tự đặc biệt hoặc số
    const namePattern = /^[A-Za-zÀ-ỹ\s]+$/; 
    if (!namePattern.test(fullname)) {
        alert("Họ tên không được chứa số hoặc ký tự đặc biệt!");
        return false;
    }

    // ✅ Kiểm tra định dạng email hợp lệ (vd: abc@gmail.com hoặc abc@vnua.edu.vn)
    const emailPattern = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-z]{2,}$/;
    if (!emailPattern.test(email)) {
        alert("Email không hợp lệ! Vui lòng nhập đúng định dạng như abc@gmail.com hoặc email của bạn.");
        return false;
    }

    // ✅ Kiểm tra độ dài mật khẩu
    if (password.length < 6) {
        alert("Mật khẩu phải có ít nhất 6 ký tự!");
        return false;
    }

    // ✅ Kiểm tra khớp mật khẩu
    if (password !== confirmPassword) {
        alert("Mật khẩu xác nhận không trùng khớp!");
        return false;
    }
    
 	// Kiểm tra ký tự đặc biệt nguy hiểm
    const specialCharRegex = /[<>'";]/;
    if (specialCharRegex.test(password)) {
        alert("Mật khẩu không được chứa ký tự đặc biệt như <, >, ', \", ;");
        return false;
    }

    return true; // Hợp lệ
}
</script>
</body>
</html>