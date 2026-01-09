<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="model.User" %>
<%@ page import="model.CartItem" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.DecimalFormat" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %> 
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> 

<%
    // KHỐI CODE JAVA GIỮ NGUYÊN
    User user = (User) session.getAttribute("user");
    List<CartItem> cartList = (List<CartItem>) session.getAttribute("cart"); 

    double subTotal = 0;
    if (cartList != null) {
        for (CartItem item : cartList) {
            if (item != null) { 
                subTotal += item.getGia() * item.getSoLuong();
            }
        }
    }

    DecimalFormat decimalFormat = new DecimalFormat("###,###");
%>

<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet" />
    
    <style>
        /* CSS Cập nhật cho trang giỏ hàng */
        :root {
            --primary-color: #004aad; /* Màu xanh chính */
            --secondary-color: #e60000; /* Màu đỏ cho tổng tiền/xóa */
            --bg-light: #f4f7ff;
            --text-dark: #333;
            --text-light: #666;
        }

        /* Loại bỏ CSS body và html */
        
        main { 
            max-width: 1200px; 
            margin: 20px auto; /* Điều chỉnh margin */
            padding: 20px; 
            min-height: 80vh; 
        }

        /* --- Tiêu đề --- */
        h2 { 
            text-align: center; 
            color: var(--primary-color); 
            margin-bottom: 40px; 
            font-weight: 700;
            text-transform: uppercase;
        }
        
        /* --- Container Chính --- */
        .cart-container {
            display: flex;
            gap: 30px;
            flex-wrap: wrap; 
        }
        
        /* --- Phần Chi tiết Giỏ Hàng --- */
        .cart-items {
            flex: 2;
            min-width: 60%; 
            background: #fff;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
        }
        
        /* --- Phần Tổng Kết --- */
        .cart-summary {
            flex: 1;
            min-width: 300px;
            background: #fff;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
            height: fit-content;
        }
        
        /* --- Bảng Giỏ Hàng --- */
        .cart-table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0 10px; 
            margin-bottom: 20px;
        }
        
        .cart-table th, .cart-table td {
            padding: 15px 10px;
            text-align: left;
        }

        .cart-table thead th {
             border-bottom: 2px solid var(--primary-color);
             font-weight: 600;
             color: var(--primary-color);
             text-transform: uppercase;
        }

        .cart-table tbody tr {
            background-color: #fff;
            border-bottom: 1px solid #eee;
        }
        
        .item-info {
            display: flex;
            align-items: center;
        }
        
        /* Đảm bảo đường dẫn hình ảnh tương đối đúng trong iframe */
        .item-info img {
            width: 80px; 
            height: 80px;
            object-fit: cover;
            margin-right: 15px;
            border-radius: 8px;
            border: 1px solid #ddd;
        }
        
        .item-name {
            font-weight: 600;
            color: var(--text-dark);
            font-size: 1em;
        }

        .item-price {
            color: var(--secondary-color);
            font-weight: 600;
        }
        
        .quantity-control input {
            width: 60px;
            text-align: center;
            border: 1px solid #ddd;
            border-radius: 6px;
            padding: 8px 5px;
            background-color: #f9f9f9;
        }
        
        .remove-btn {
            color: var(--text-light);
            cursor: pointer;
            font-size: 1.5em;
            transition: color 0.2s;
            display: inline-block;
        }
        
        .remove-btn:hover {
            color: var(--secondary-color);
            transform: scale(1.1);
        }
        
        /* --- Tổng Kết Giỏ Hàng --- */
        .cart-summary h3 {
            color: var(--primary-color);
            border-bottom: 2px solid #eee;
            padding-bottom: 15px;
            margin-bottom: 20px;
        }

        .summary-item {
            display: flex;
            justify-content: space-between;
            padding: 12px 0;
            border-bottom: 1px dashed #eee;
            color: var(--text-light);
        }
        
        .summary-total {
            padding: 20px 0 10px;
            margin-top: 15px;
            font-size: 1.3em;
            font-weight: 700;
            color: var(--secondary-color);
            border-top: 2px solid var(--primary-color);
        }
        
        /* --- Nút Thanh Toán --- */
        .btn-checkout {
            display: block;
            width: 100%;
            padding: 14px;
            background-color: var(--secondary-color);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 1.1em;
            font-weight: 600;
            cursor: pointer;
            transition: background-color 0.3s, transform 0.1s;
            margin-top: 25px;
            text-align: center;
            text-decoration: none;
            box-shadow: 0 4px 6px rgba(230,0,0,0.2);
        }

        .btn-checkout:hover {
            background-color: #b30000;
            transform: translateY(-2px);
        }
        
        /* --- Giỏ Hàng Trống --- */
        .empty-cart {
            text-align: center;
            padding: 80px 20px;
            color: var(--text-light);
            font-size: 1.2em;
        }
        
        .empty-cart .bx {
            font-size: 80px;
            color: #ccc;
            margin-bottom: 15px;
        }

        /* --- Thông báo --- */
        .message-box {
            background-color: #d4edda; 
            color: #155724; 
            padding: 15px; 
            border-radius: 8px; 
            margin-bottom: 30px;
            border: 1px solid #c3e6cb;
            font-weight: 500;
        }

        @media (max-width: 900px) {
            .cart-container {
                flex-direction: column;
            }
            .cart-items, .cart-summary {
                min-width: 100%;
            }
        }
    </style>
</head>

<main class="container">
    <main>
        <h2><i class="bx bx-cart-alt"></i> GIỎ HÀNG CỦA BẠN</h2>
        
        <% 
            String cartMessage = (String) session.getAttribute("cartMessage");
            if (cartMessage != null) {
        %>
            <div class="message-box">
                <%= cartMessage %>
            </div>
        <% 
                session.removeAttribute("cartMessage");
            }
        %>
        
        <div class="cart-container">
            <div class="cart-items">
                <% if (cartList == null || cartList.isEmpty()) { %>
                    <div class="empty-cart">
                        <i class="bx bx-shopping-bag"></i>
                        <p>Giỏ hàng của bạn đang trống.</p>
                        <a href="<%= request.getContextPath() %>/products.jsp" class="btn-checkout" style="width: 50%; margin: 20px auto; background-color: var(--primary-color);">Tiếp tục mua sắm</a>
                    </div>
                <% } else { %>
                    <table class="cart-table">
                        <thead>
                            <tr>
                                <th style="width: 40%;">Sản phẩm</th>
                                <th style="width: 15%;">Giá</th>
                                <th style="width: 15%;">Số lượng</th>
                                <th style="width: 20%;">Thành tiền</th>
                                <th style="width: 10%;">Xóa</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for (CartItem item : cartList) { 
                                if (item != null) {
                            %>
                            <tr>
                                <td>
                                    <div class="item-info">
                                        <img src="<%= item.getAnh() %>"
     										onerror="this.onerror=null;this.src='<%= request.getContextPath() %>/img/default.jpg';"
     										alt="<%= item.getTenSanPham() %>">
                                        <span class="item-name"><%= item.getTenSanPham() %></span>
                                    </div>
                                </td>
                                
                                <td class="item-price"><%= decimalFormat.format(item.getGia()) %> đ</td> 
                                
                                <td class="quantity-control">
                                    <input type="number" name="soLuong_<%= item.getMaSanPham() %>" 
                                           value="<%= item.getSoLuong() %>" min="1" readonly>
                                </td>
                                
                                <td style="font-weight: 600;"><%= decimalFormat.format(item.getGia() * item.getSoLuong()) %> đ</td>
                                
                                <td>
                                    <a href="<%= request.getContextPath() %>/CartServlet?action=remove&maSanPham=<%= item.getMaSanPham() %>" class="remove-btn" title="Xóa sản phẩm">
                                        <i class="bx bx-trash"></i>
                                    </a>
                                </td>
                            </tr>
                            <% 
                                } 
                            } 
                            %>
                        </tbody>
                    </table>
                <% } %>
            </div>
            
            <% if (cartList != null && !cartList.isEmpty()) { %>
                <div class="cart-summary">
                    <h3><i class="bx bx-notepad"></i> TÓM TẮT ĐƠN HÀNG</h3>
                    
                    <div class="summary-item">
                        <span>Tạm tính (<%= cartList.size() %> sản phẩm):</span>
                        <span><%= decimalFormat.format(subTotal) %> đ</span>
                    </div>
                    
                    <div class="summary-item">
                        <span>Phí vận chuyển:</span>
                        <span style="color: var(--primary-color); font-weight: 600;">Miễn phí</span>
                    </div>
                    
                    <div class="summary-total">
                        <span>TỔNG CỘNG:</span>
                        <span style="float: right;"><%= decimalFormat.format(subTotal) %> đ</span>
                    </div>
                    
                    <% 
                        // Kiểm tra nếu người dùng chưa đăng nhập, chuyển hướng đến trang đăng nhập/thanh toán.
                        String checkoutUrl = (user == null) 
                                ? request.getContextPath() + "/login_register/login.jsp?redirect=thanhtoan"
                                : request.getContextPath() + "/thanhtoan.jsp";
                    %>
                    <a href="<%= checkoutUrl %>" class="btn-checkout">
                        <i class="bx bx-chevrons-right"></i> TIẾN HÀNH THANH TOÁN
                    </a>
                </div>
            <% } %>
        </div>
    </main>
</main>