<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="model.User" %>
<%@ page import="model.Order" %> 
<%@ page import="DAO.OrderDAO" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>

<%
    User user = (User) session.getAttribute("user");
    
    // 1. Kiểm tra đăng nhập (Logic này sẽ được xử lý lại)
    // Nếu trang này được nhúng trong iframe, logic redirect sẽ không hoạt động tốt.
    // Tùy chọn: Bạn có thể đặt logic này trong một Servlet để xử lý an toàn hơn.
    if (user == null) {
        // Nếu chưa đăng nhập, chỉ hiển thị thông báo.
        // response.sendRedirect(request.getContextPath() + "/login_register/login.jsp"); // Đã bị loại bỏ
%>
        <div style="text-align: center; padding: 100px 20px; font-size: 1.5em; color: #721c24; background-color: #f8d7da; margin: 20px; border-radius: 10px;">
            <i class='bx bx-lock-alt' style="font-size: 50px;"></i>
            <p>Vui lòng <a href="<%=request.getContextPath() %>/login_register/login.jsp" style="color: var(--primary-color); font-weight: 600;">đăng nhập</a> để xem lịch sử đơn hàng.</p>
        </div>
        <main></main>
<% 
        return;
    }
    
    // 2. Lấy danh sách đơn hàng từ DAO
    OrderDAO orderDAO = new OrderDAO();
    List<Order> orderList = orderDAO.getAllOrdersByUser(user.getEmail());
    
    SimpleDateFormat dateFormat = new SimpleDateFormat("dd/MM/yyyy HH:mm");
%>

<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Lịch Sử Đơn Hàng - Samba Sport</title>
    <link href="https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet" />
  
    <style>
        /* Định nghĩa biến CSS */
        :root {
            --primary-color: #004aad; /* Xanh chính */
            --accent-color: #007bff; /* Xanh nút */
            --bg-light: #f4f7ff;
            --text-dark: #333;
        }

        /* Loại bỏ style cho body */
        
        main {
            max-width: 1100px;
            margin: 20px auto; /* Điều chỉnh margin cho iframe */
            background: #fff;
            padding: 30px;
            border-radius: 16px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.1);
            min-height: 600px;
        }

        h2 {
            text-align: center;
            color: var(--primary-color);
            margin-bottom: 30px;
            font-weight: 700;
            text-transform: uppercase;
        }
        
        /* --- Bảng Đơn hàng --- */
        .order-table {
            width: 100%;
            border-collapse: separate; 
            border-spacing: 0 10px; 
            margin-top: 20px;
        }
        
        .order-table th {
            background-color: var(--primary-color);
            color: white;
            font-weight: 600;
            padding: 15px 10px;
            text-align: center;
            text-transform: uppercase;
            font-size: 14px;
            position: sticky;
            top: 0;
            z-index: 10;
        }

        .order-table tbody tr {
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.05);
            transition: transform 0.2s;
        }
        .order-table tbody tr:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }

        .order-table td {
            padding: 15px 10px;
            text-align: center;
            border: none; 
            color: var(--text-dark);
            font-weight: 500;
        }
        
        /* Style trạng thái */
        .status {
            font-weight: 700;
            padding: 6px 10px;
            border-radius: 20px; 
            font-size: 13px;
            display: inline-block;
            min-width: 100px;
            text-transform: uppercase;
        }
        .status-PENDING { background-color: #fff3cd; color: #856404; } 
        .status-CONFIRMED { background-color: #cce5ff; color: #004085; } 
        .status-SHIPPED { background-color: #d1ecf1; color: #0c5460; } 
        .status-COMPLETED { background-color: #d4edda; color: #155724; } 
        .status-CANCELLED { background-color: #f8d7da; color: #721c24; } 
        
        /* Nút xem chi tiết */
        .btn-detail {
            background-color: var(--accent-color);
            color: white;
            border: none;
            padding: 8px 15px;
            border-radius: 8px;
            cursor: pointer;
            text-decoration: none;
            transition: background-color 0.3s;
            font-size: 14px;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
        }
        .btn-detail:hover {
            background-color: #0056b3;
        }
        .btn-detail i {
            margin-right: 5px;
        }

        .no-orders {
            text-align: center;
            padding: 80px;
            font-size: 1.2em;
            color: #666;
        }

        .no-orders .bx {
            font-size: 60px;
            color: #ccc;
            margin-bottom: 15px;
        }
    </style>
</head>

<main>
    <h2><i class='bx bx-receipt'></i> LỊCH SỬ ĐƠN HÀNG</h2>
    
    <% 
    // Nếu user đã được kiểm tra và không null, ta mới render bảng
    if (user != null) {
        if (orderList.isEmpty()) { 
    %>
        <div class="no-orders">
            <i class='bx bx-archive'></i>
            <p>Bạn chưa có đơn hàng nào.</p>
            <p style="margin-top: 25px;">
                <a href="<%= request.getContextPath() %>/products.jsp" class="btn-detail" style="background-color: var(--primary-color);">
                    <i class='bx bx-store-alt'></i> Bắt đầu mua sắm ngay
                </a>
            </p>
        </div>
    <% } else { %>
        <table class="order-table">
            <thead>
                <tr>
                    <th>Mã ĐH</th>
                    <th>Người nhận</th>
                    <th>Ngày đặt</th>
                    <th>Tổng tiền</th>
                    <th>Trạng thái</th>
                    <th>Thao tác</th>
                </tr>
            </thead>
            <tbody>
                <% for (Order order : orderList) { %>
                    <tr>
                        <td>#<%= order.getMaDonHang() %></td>
                        <td><%= order.getTenNguoiNhan() %></td>
                        <td><%= dateFormat.format(order.getNgayDatHang()) %></td>
                        <td><%= String.format("%,.0f", order.getTongTien()) %> đ</td>
                        <td>
                            <span class="status status-<%= order.getTrangThai() %>">
                                <% 
                                    String statusText = order.getTrangThai();
                                    switch (statusText) {
                                        case "PENDING": statusText = "Chờ xác nhận"; break;
                                        case "CONFIRMED": statusText = "Đã xác nhận"; break;
                                        case "SHIPPED": statusText = "Đang Giao"; break;
                                        case "COMPLETED": statusText = "Hoàn thành"; break;
                                        case "CANCELLED": statusText = "Đã Hủy"; break;
                                    }
                                %>
                                <%= statusText %>
                            </span>
                        </td>
                        <td>
                            <a href="chitietdonhang.jsp?maDonHang=<%= order.getMaDonHang() %>" class="btn-detail">
                                <i class='bx bx-detail'></i> Chi Tiết
                            </a>
                        </td>
                    </tr>
                <% } %>
            </tbody>
        </table>
    <% } 
    } // Kết thúc if (user != null)
    %>
</main>