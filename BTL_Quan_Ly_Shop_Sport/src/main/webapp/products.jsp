<%@ page import="java.sql.*" %>
<%@ page import="DAO.DBConnection" %>
<%@ page import="model.User" %>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>

<%
    // Lấy thông tin User (nếu cần cho các logic khác, nhưng đã bỏ header)
    User user = (User) session.getAttribute("user");
%>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Tất Cả Sản Phẩm Sport</title>
    <link href="https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet" />
    
    <style>
        /* Định nghĩa biến CSS */
        :root {
            --primary-color: #004aad; /* Xanh chính */
            --secondary-color: #e60000; /* Đỏ giá */
            --btn-add: #007bff; /* Xanh nút thêm */
            --bg-light: #f4f7ff;
            --box-shadow: 0 6px 20px rgba(0,0,0,0.08);
        }

        body {
            background-color: var(--bg-light);
            min-height: 100vh;
            margin: 0;
            padding: 0;
            font-family: 'Poppins', sans-serif;
        }

        /* --- LOGIC VÀ GIAO DIỆN CHUNG --- */
        .main-content {
            padding: 20px 15px;
            max-width: 1400px; 
            margin: 0 auto; 
        }
        /* --- Tiêu đề trang --- */
        h1 {
            text-align: center;
            margin: 40px 0;
            color: var(--primary-color);
            font-size: 32px;
            font-weight: 700;
            text-transform: uppercase;
        }

        /* --- Lưới Sản phẩm --- */
        .khungsp {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 25px; /* Tăng khoảng cách giữa các SP */
            margin: 20px auto 60px;
        }

        .sp {
            background: #fff;
            border-radius: 15px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            padding: 20px;
            text-align: center;
            transition: 0.3s;
            width: 280px; /* Định kích thước cố định để dễ quản lý */
            flex-shrink: 0;
        }

        .sp:hover {
            transform: translateY(-8px);
            box-shadow: var(--box-shadow);
        }

        .anhsp img {
            width: 100%;
            height: 220px;
            object-fit: cover;
            border-radius: 10px;
            border: 1px solid #eee;
        }

        .tensp {
            font-size: 19px;
            font-weight: 600;
            margin-top: 15px;
            min-height: 50px; /* Đảm bảo chiều cao thống nhất */
            color: #002b5c;
            line-height: 1.3;
        }

        .price {
            color: var(--secondary-color);
            font-size: 20px;
            font-weight: 700;
            margin: 10px 0 15px;
        }
        
        /* --- Nút Hành động --- */
        .nut-actions {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 10px;
        }

        .sp form {
            width: 48%; /* Chia đôi không gian cho 2 nút */
            margin: 0;
        }

        .sp button {
            background-color: var(--btn-add);
            color: white;
            border: none;
            padding: 10px 0; 
            border-radius: 8px;
            cursor: pointer;
            font-size: 14px;
            width: 100%; 
            transition: background-color 0.3s;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .sp button i {
            margin-right: 5px;
            font-size: 16px;
        }

        .sp form:first-child button {
            background-color: var(--primary-color);
        }
        .sp form:first-child button:hover {
            background-color: #003366;
        }

        .sp form:last-child button {
            background-color: var(--secondary-color);
        }
        .sp form:last-child button:hover {
            background-color: #b30000;
        }

        .xemct {
            display: block;
            margin-top: 15px;
            color: var(--primary-color);
            text-decoration: none;
            font-weight: 600;
            cursor: pointer;
            font-size: 15px;
        }

        .xemct:hover {
            text-decoration: underline;
        }

        /* --- Popup Chi tiết --- */
        .popup {
            display: none;
            position: fixed;
            z-index: 1000;
            top: 0; left: 0;
            width: 100%; height: 100%;
            background: rgba(0,0,0,0.6);
            backdrop-filter: blur(2px);
        }

        .popup-content {
            background: #fff;
            margin: 10% auto;
            padding: 30px;
            border-radius: 15px;
            width: 450px;
            max-width: 90%;
            box-shadow: 0 5px 20px rgba(0,0,0,0.5);
            position: relative;
        }

        .popup-content h2 {
            color: var(--primary-color);
            margin-bottom: 15px;
            text-align: left;
            border-bottom: 2px solid #eee;
            padding-bottom: 10px;
        }

        .popup-content p {
            color: #555;
            line-height: 1.6;
            margin-top: 0;
        }

        .close-btn {
            position: absolute;
            top: 10px; right: 15px;
            font-size: 30px;
            color: #333;
            cursor: pointer;
            transition: color 0.2s;
        }
        .close-btn:hover {
            color: var(--secondary-color);
        }
    </style>
</head>

<body>

<main class="main-content">
    <%-- LOGIC GỬI THÔNG BÁO LÊN TRANG CHỦ --%>
    <% 
        String message = (String) session.getAttribute("cartMessage");
        if (message != null) {
    %>
        <script>
        
            // Sử dụng postMessage để gửi thông báo lên cửa sổ cha
            window.parent.postMessage({
                type: 'cartUpdate',
                message: '<%= message.replace("'", "\\'") %>'
            }, '*'); // '*' là cho phép gửi đến mọi origin, nên thay bằng origin cụ thể nếu có thể

            // Xóa thông báo khỏi session ngay sau khi gửi thành công
            <% session.removeAttribute("cartMessage"); %>
        </script>
    <% 
        }
    %>
    
    <h1><i class='bx bx-store-alt'></i> TẤT CẢ SẢN PHẨM</h1>

    <div class="khungsp">
        <%
            Connection conn = null;
            Statement st = null;
            ResultSet rs = null;
            try {
                conn = DBConnection.getConnection();
                st = conn.createStatement();
                
                // Phải lấy MaSP, tenSP, gia, anh, chitiet để hiển thị và thêm vào giỏ hàng
                rs = st.executeQuery("SELECT MaSP, tenSP, gia, anh, chitiet FROM tblsanpham");

                while (rs.next()) {
                	
                    // Lấy các giá trị cần thiết
                    String maSP = rs.getString("MaSP"); 
                    String ten = rs.getString("tenSP");
                    double gia = rs.getDouble("gia");
                    String anh = rs.getString("anh");
                    String chitiet = rs.getString("chitiet");
        %>
        <div class="sp">
            <div class="anhsp">
                    <img src="<%= request.getContextPath() + "/" + anh %>" alt="<%= ten %>">
            </div>
            <h3 class="tensp"><%= ten %></h3>
            <div class="price"><%= String.format("%,.0f", gia) %> đ</div>
            
            <div class="nut-actions">
                <form action="<%=request.getContextPath()%>/CartServlet" method="POST">
                    <input type="hidden" name="action" value="add">
                    <input type="hidden" name="maSanPham" value="<%= maSP %>">
                    <input type="hidden" name="tenSanPham" value="<%= ten %>">
                    <input type="hidden" name="gia" value="<%= gia %>">
                    <input type="hidden" name="soLuong" value="1"> 
                   	<input type="hidden" name="anh" value="<%= request.getContextPath() + "/" + anh %>">
                    <button type="submit"><i class='bx bx-cart-add'></i> Thêm vào giỏ</button>
                </form>
                
                <form action="<%=request.getContextPath()%>/CartServlet" method="POST">
                    <input type="hidden" name="action" value="addAndCheckout"> 
                    <input type="hidden" name="maSanPham" value="<%= maSP %>">
                    <input type="hidden" name="tenSanPham" value="<%= ten %>">
                    <input type="hidden" name="gia" value="<%= gia %>">
                    <input type="hidden" name="soLuong" value="1">
                    <input type="hidden" name="anh" value="<%= request.getContextPath() + "/" + anh %>">
                    <button type="submit" class="btn-buy-now"><i class='bx bx-credit-card'></i> Mua ngay</button>
                </form>
            </div>
            <a class="xemct" onclick="showPopup('<%= ten.replace("'", "\\'") %>', `<%= chitiet.replace("\n", "<br>").replace("'", "\\'") %>`)">
                <i class='bx bx-info-circle'></i> Xem chi tiết
            </a>
        </div>
        <%
                }
            } catch (Exception e) {
                out.println("<p style='color:var(--secondary-color);text-align:center; padding: 50px;'>Lỗi kết nối hoặc truy vấn CSDL. Vui lòng kiểm tra lại. Chi tiết: " + e.getMessage() + "</p>");
            } finally {
                // Đóng ResultSet, Statement và Connection
                if (rs != null) try { rs.close(); } catch (SQLException ignore) {}
                if (st != null) try { st.close(); } catch (SQLException ignore) {}
                // Lưu ý: Tùy thuộc vào cách DBConnection được triển khai, cần đảm bảo kết nối được đóng đúng cách.
                if (conn != null) try { conn.close(); } catch (SQLException ignore) {}
            }
        %>
    </div>

    <div id="popup" class="popup">
        <div class="popup-content">
            <span class="close-btn" onclick="closePopup()">&times;</span>
            <h2 id="popup-title"></h2>
            <p id="popup-detail"></p>
        </div>
    </div>
</main>

<script>
    function showPopup(ten, chitiet) {
        document.getElementById('popup-title').innerText = ten;
        // Sử dụng innerHTML để hiển thị chi tiết sản phẩm nếu có thẻ <br> (do .replace("\n", "<br>") ở trên)
        document.getElementById('popup-detail').innerHTML = chitiet; 
        document.getElementById('popup').style.display = 'block';
    }

    function closePopup() {
        document.getElementById('popup').style.display = 'none';
    }

    // Ẩn popup khi click ra ngoài
    window.onclick = function(event) {
        const popup = document.getElementById('popup');
        if (event.target === popup) {
            popup.style.display = 'none';
        }
    }
</script>

</body>
</html>