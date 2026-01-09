<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="model.User" %>
<%@ page import="model.CartItem" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.DecimalFormat" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %> 
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> 

<%
    // Lấy đối tượng User và CartItem từ Session
    User user = (User) session.getAttribute("user");
    List<CartItem> cartList = (List<CartItem>) session.getAttribute("cart");
    
    // ================== LOGIC KIỂM TRA & CHUYỂN HƯỚNG ==================
    // Cần đảm bảo logic này được thực thi đầu tiên
    if (user == null) {
        session.setAttribute("authMessage", "Vui lòng đăng nhập để tiến hành thanh toán.");
        response.sendRedirect(request.getContextPath() + "/login_register/login.jsp");
        return;
    }
    
    if (cartList == null || cartList.isEmpty()) {
        session.setAttribute("cartMessage", "Giỏ hàng của bạn đang trống. Vui lòng thêm sản phẩm trước khi thanh toán.");
        response.sendRedirect(request.getContextPath() + "/giohang.jsp");
        return;
    }
    
    // ================== LOGIC TÍNH TOÁN ==================
    double subTotal = 0;
    for (CartItem item : cartList) {
        if (item != null) { 
            subTotal += item.getGia() * item.getSoLuong();
        }
    }
    
    // Định nghĩa phí vận chuyển cố định
    double shippingFee = 30000; 
    
    // Logic miễn phí vận chuyển (ví dụ: đơn hàng trên 500k)
    /*
    if (subTotal >= 500000) {
        shippingFee = 0;
    } else {
        shippingFee = 30000; 
    }
    */

    double totalAmount = subTotal + shippingFee;
    
    DecimalFormat decimalFormat = new DecimalFormat("###,###");
    
    // 4. KHAI BÁO BIẾN DỮ LIỆU USER (Dùng để điền vào form)
    String fullname = (user.getFullname() != null) ? user.getFullname() : "";
    String phone = (user.getPhone() != null) ? user.getPhone() : "";
    String address = (user.getAddress() != null) ? user.getAddress() : "";
    String email = (user.getEmail() != null) ? user.getEmail() : "";
%>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Thanh Toán Đơn Hàng - Sport</title>
  <link href="https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css" rel="stylesheet" />
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet" />
  
  <style>
    :root {
        --primary-color: #004aad; /* Màu xanh chính */
        --accent-color: #e60000; /* Màu đỏ cho tổng tiền */
        --bg-light: #f4f7ff;
        --text-dark: #333;
    }
    
    body { 
        font-family: 'Poppins', sans-serif; 
        margin: 0; 
        padding: 0; 
        background-color: var(--bg-light); 
    }
    
    main { 
        max-width: 1000px; 
        margin: 50px auto; 
        padding: 20px; 
        min-height: 80vh; 
    }
    
    h2 { 
        text-align: center; 
        color: var(--primary-color); 
        margin-bottom: 40px; 
        font-weight: 700;
        text-transform: uppercase;
    }
    
    /* --- Container Chính --- */
    .checkout-container { 
        display: flex; 
        gap: 30px; 
        flex-wrap: wrap; 
    }
    
    /* --- Phần Thông tin & Summary Box --- */
    .billing-info, .order-summary { 
        background: #fff; 
        padding: 30px; 
        border-radius: 15px; 
        box-shadow: 0 6px 20px rgba(0,0,0,0.08); 
    }
    
    .billing-info { 
        flex: 2; 
        min-width: 55%; 
    }
    
    .order-summary { 
        flex: 1; 
        min-width: 300px; 
        height: fit-content;
    }
    
    /* --- Form Styling --- */
    .billing-info h3, .order-summary h3 {
        color: var(--primary-color);
        border-bottom: 2px solid #eee;
        padding-bottom: 10px;
        margin-bottom: 20px;
        font-weight: 600;
    }
    
    .form-group { 
        margin-bottom: 20px; 
    }
    
    .form-group label { 
        display: block; 
        font-weight: 500; 
        margin-bottom: 5px; 
        color: var(--text-dark); 
    }
    
    .form-group input, .form-group textarea, .form-group select { 
        width: 100%; 
        padding: 12px; 
        border: 1px solid #ddd; 
        border-radius: 8px; 
        box-sizing: border-box; 
        font-family: 'Poppins', sans-serif; 
        transition: all 0.3s;
    }
    
    .form-group input:focus, .form-group textarea:focus, .form-group select:focus { 
        border-color: var(--primary-color); 
        box-shadow: 0 0 0 3px rgba(0, 74, 173, 0.1);
        outline: none; 
    }

    /* Fix Email readonly */
    #email { 
        background-color: #f5f5f5; 
        color: #777;
    }

    /* --- Summary Styling --- */
    .product-list { 
        max-height: 250px; 
        overflow-y: auto; 
        margin-bottom: 15px; 
        padding-right: 10px; 
    }

    .product-list h4 {
        margin-top: 0;
        color: var(--text-dark);
        font-weight: 600;
        margin-bottom: 10px;
    }

    .product-item { 
        font-size: 0.9em; 
        padding: 8px 0; 
        color: #555; 
        border-bottom: 1px dotted #eee;
    }
    
    .product-item:last-child {
        border-bottom: none;
    }

    .summary-item { 
        display: flex; 
        justify-content: space-between; 
        padding: 12px 0; 
        border-bottom: 1px dashed #eee; 
    }

    .summary-item span:first-child {
        color: var(--text-dark);
        font-weight: 500;
    }
    
    .summary-total { 
        padding: 20px 0; 
        margin-top: 15px; 
        font-size: 1.4em; 
        font-weight: 700; 
        color: var(--accent-color); 
        border-top: 3px solid var(--primary-color); 
    }
    
    /* --- Button --- */
    .btn-checkout { 
        display: block; 
        width: 100%; 
        padding: 15px; 
        background-color: var(--accent-color); 
        color: white; 
        border: none; 
        border-radius: 8px; 
        font-size: 1.15em; 
        font-weight: 600; 
        cursor: pointer; 
        transition: background-color 0.3s, transform 0.1s; 
        margin-top: 30px; 
        box-shadow: 0 4px 6px rgba(230, 0, 0, 0.2);
    }

    .btn-checkout:hover { 
        background-color: #b30000;
        transform: translateY(-1px);
    }

    /* --- Responsive --- */
    @media (max-width: 900px) {
        .checkout-container {
            flex-direction: column;
        }
        .billing-info, .order-summary {
            min-width: 100%;
        }
    }
  </style>
</head>

<body>
    <main>
        <h2><i class="bx bx-credit-card-alt"></i> THANH TOÁN ĐƠN HÀNG</h2>
        
        <form action="<%= request.getContextPath() %>/checkout" method="post" class="checkout-container">
            <div class="billing-info">
                <h3>1. Thông Tin Giao Hàng</h3>
                <div class="form-group">
                    <label for="tenNguoiNhan">Tên người nhận (*)</label>
                    <input type="text" id="tenNguoiNhan" name="tenNguoiNhan" value="<%= fullname %>" required />
                </div>
                <div class="form-group">
                    <label for="soDienThoai">Số điện thoại (*)</label>
                    <input type="tel" id="soDienThoai" name="soDienThoai" value="<%= phone %>" required />
                </div>
                <div class="form-group">
                    <label for="email">Email (*)</label>
                    <input type="email" id="email" name="email" value="<%= email %>" readonly required />
                </div>
                <div class="form-group">
                    <label for="diaChiGiaoHang">Địa chỉ giao hàng (*)</label>
                    <input type="text" id="diaChiGiaoHang" name="diaChiGiaoHang" value="<%= address %>" placeholder="Ví dụ: Số nhà, Tên đường, Phường/Xã, Quận/Huyện, Tỉnh/Thành phố" required />
                </div>
                
                <h3 style="margin-top: 30px;">2. Phương Thức Thanh Toán</h3>
                <div class="form-group">
                    <label for="phuongThucThanhToan">Chọn Phương Thức (*)</label>
                    <select id="phuongThucThanhToan" name="phuongThucThanhToan" required>
                        <option value="COD" selected>Thanh toán khi nhận hàng (COD)</option>
                        <option value="BANK_TRANSFER">Chuyển khoản Ngân hàng</option>
                    </select>
                </div>
                
                <h3 style="margin-top: 30px;">3. Ghi Chú</h3>
                <div class="form-group">
                    <label for="ghiChu">Ghi chú cho đơn hàng (Tùy chọn)</label>
                    <textarea id="ghiChu" name="ghiChu" rows="3" placeholder="Ví dụ: Giao hàng giờ hành chính, gọi điện trước khi giao..."></textarea>
                </div>
            </div>
            
            <div class="order-summary">
                <h3><i class="bx bx-receipt"></i> Tóm Tắt Đơn Hàng</h3>
                
                <div class="product-list">
                    <h4>Sản phẩm (<%= cartList.size() %>)</h4>
                    <% for (CartItem item : cartList) { 
                        if (item != null) {
                    %>
                        <div class="product-item">
                            <span style="font-weight: 500; color: var(--primary-color);"><%= item.getTenSanPham() %></span> (x<%= item.getSoLuong() %>)
                            <span style="float: right;"><%= decimalFormat.format(item.getGia() * item.getSoLuong()) %> đ</span>
                        </div>
                    <% 
                        }
                    } 
                    %>
                </div>
                
                <div class="summary-item">
                    <span>Tạm tính:</span>
                    <span><%= decimalFormat.format(subTotal) %> đ</span>
                </div>
                <div class="summary-item">
                    <span>Phí vận chuyển:</span>
                    <span><%= decimalFormat.format(shippingFee) %> đ</span>
                </div>
                
                <div class="summary-total">
                    <span>TỔNG CỘNG:</span>
                    <span style="float: right;"><%= decimalFormat.format(totalAmount) %> đ</span>
                </div>
                
                <input type="hidden" name="tongTien" value="<%= totalAmount %>">
                
                <button type="submit" class="btn-checkout">
                    <i class="bx bx-check-circle"></i> XÁC NHẬN & ĐẶT HÀNG
                </button>
            </div>
        </form>
    </main>

    </body>
</html>