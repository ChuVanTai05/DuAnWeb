<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="model.User" %>
<%@ page import="model.Order" %>
<%@ page import="model.OrderDetail" %>
<%@ page import="DAO.OrderDAO" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.text.DecimalFormat" %>

<%
    User user = (User) session.getAttribute("user");
    
    // 1. Kiểm tra đăng nhập
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login_register/login.jsp");
        return;
    }
    
    // 2. Lấy MaDonHang từ URL
    String maDonHangParam = request.getParameter("maDonHang");
    int maDonHang = -1;
    Order orderHeader = null;
    List<OrderDetail> details = null;
    
    try {
        maDonHang = Integer.parseInt(maDonHangParam);
        OrderDAO orderDAO = new OrderDAO();
        
        // 3. Lấy thông tin Header đơn hàng (kiểm tra quyền)
        orderHeader = orderDAO.getOrderHeaderById(maDonHang, user.getEmail());
        
        // 4. Kiểm tra quyền và tồn tại
        if (orderHeader == null) {
            response.sendRedirect(request.getContextPath() + "/donhang.jsp?error=notfound");
            return;
        }
        
        // 5. Lấy chi tiết sản phẩm
        details = orderDAO.getOrderDetailsByOrderId(maDonHang);
        
    } catch (NumberFormatException | NullPointerException e) {
        response.sendRedirect(request.getContextPath() + "/donhang.jsp?error=invalidid");
        return;
    }
    
    // Định dạng ngày tháng và tiền tệ
    SimpleDateFormat dateFormat = new SimpleDateFormat("dd/MM/yyyy HH:mm");
    DecimalFormat decimalFormat = new DecimalFormat("###,###");
%>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Chi Tiết Đơn Hàng #<%= maDonHang %> - Samba Sport</title>
  <link rel="icon" href="img/logo.jpg" type="image/png" />
  <link href="https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css" rel="stylesheet" />
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet" />
  <link rel="stylesheet" href="./css/style.css" /> 
  
<style>
    /* CSS chung (Đã có trong style.css hoặc được nhúng ở donhang.jsp, chỉ thêm phần chi tiết) */
  main {
  /* Tăng chiều rộng tối đa */
  max-width: 1100px; /* Tăng từ 1000px lên 1100px */
  margin: 50px auto;
  background: #fff;
  padding: 30px;
  border-radius: 16px;
  box-shadow: 0 2px 10px rgba(0,0,0,0.1);
  margin-top: 160px;
  min-height: 850px; /* Tăng từ 500px lên 700px */
}
    h2 {
      text-align: center;
      color: #004aad;
      margin-bottom: 30px;
    }
    
    /* Box chứa thông tin */
    .info-box {
        margin-bottom: 30px;
        padding: 20px;
        border: 1px solid #ddd;
        border-radius: 8px;
    }
    .info-box h3 { 
        color: #004aad; 
        border-bottom: 2px solid #eee; 
        padding-bottom: 10px; 
        margin-bottom: 15px; 
        font-size: 1.2em;
    }
    .info-item { 
        display: flex; 
        justify-content: space-between; 
        padding: 8px 0; 
    }
    .info-item span:first-child { 
        font-weight: 500; 
        color: #555; 
    }

    /* Bảng chi tiết sản phẩm */
    .order-table {
        width: 100%;
        border-collapse: collapse;
    }
    .order-table th, .order-table td {
        border: 1px solid #ddd;
        padding: 12px;
        text-align: center;
    }
    .order-table th {
        background-color: #f2f2f2;
        color: #333;
        font-weight: 600;
    }
    .order-table td:nth-child(2) { text-align: left; }
    .order-table td:nth-child(4), .order-table td:nth-child(5) { text-align: right; }
    
    .total-row td { 
        font-weight: 700; 
        font-size: 1.1em; 
        color: #e60000; 
        border-top: 2px solid #004aad !important; 
    }
    
    /* Style trạng thái */
    .status {
        font-weight: 700;
        padding: 4px 8px;
        border-radius: 5px;
        font-size: 14px;
        display: inline-block;
    }
    .status-PENDING { background-color: #fff3cd; color: #856404; }
    .status-CONFIRMED { background-color: #cce5ff; color: #004085; }
    .status-SHIPPED { background-color: #d1ecf1; color: #0c5460; }
    .status-COMPLETED { background-color: #d4edda; color: #155724; }
    .status-CANCELLED { background-color: #f8d7da; color: #721c24; }
    
    .btn-detail {
        background-color: #007bff;
        color: white;
        border: none;
        padding: 8px 16px;
        border-radius: 5px;
        cursor: pointer;
        text-decoration: none;
        transition: background-color 0.3s;
        font-size: 1em;
        display: inline-block;
    }
    .btn-detail:hover {
        background-color: #0056b3;
    }
</style>
</head>

<body>
  <main>
        <h2>CHI TIẾT ĐƠN HÀNG #<%= orderHeader.getMaDonHang() %></h2>
        
        <div class="info-box">
            <h3>Thông Tin Đơn Hàng</h3>
            <div class="info-item">
                <span>Trạng thái:</span>
                <span>
                    <span class="status status-<%= orderHeader.getTrangThai() %>">
                        <%= orderHeader.getTrangThai() %>
                    </span>
                </span>
            </div>
            <div class="info-item">
                <span>Ngày đặt hàng:</span>
                <span><%= dateFormat.format(orderHeader.getNgayDatHang()) %></span>
            </div>
            <div class="info-item">
                <span>Phương thức thanh toán:</span>
                <span><%= orderHeader.getPhuongThucThanhToan().equals("COD") ? "Thanh toán khi nhận hàng (COD)" : "Chuyển khoản Ngân hàng" %></span>
            </div>
            <div class="info-item">
                <span>Ghi chú:</span>
                <span><%= orderHeader.getGhiChu() != null && !orderHeader.getGhiChu().isEmpty() ? orderHeader.getGhiChu() : "Không" %></span>
            </div>
        </div>

        <div class="info-box">
            <h3>Thông Tin Người Nhận</h3>
            <div class="info-item">
                <span>Tên người nhận:</span>
                <span><%= orderHeader.getTenNguoiNhan() %></span>
            </div>
            <div class="info-item">
                <span>Số điện thoại:</span>
                <span><%= orderHeader.getSoDienThoai() %></span>
            </div>
            <div class="info-item">
                <span>Địa chỉ giao hàng:</span>
                <span><%= orderHeader.getDiaChiGiaoHang() %></span>
            </div>
        </div>
        
        <div class="detail-products" style="margin-top: 30px;">
            <h3>Sản Phẩm Đã Mua</h3>
            <table class="order-table">
                <thead>
                    <tr>
                        <th style="width: 5%;">STT</th>
                        <th style="width: 40%;">Tên Sản Phẩm</th>
                        <th style="width: 20%;">Giá Bán (Đơn vị)</th>
                        <th style="width: 10%;">Số Lượng</th>
                        <th style="width: 25%;">Thành Tiền</th>
                    </tr>
                </thead>
                <tbody>
                    <% 
                        int stt = 1;
                        double totalCalculated = 0;
                        for (OrderDetail detail : details) { 
                            totalCalculated += detail.getThanhTien();
                    %>
                        <tr>
                            <td><%= stt++ %></td>
                            <td><%= detail.getTenSanPham() %></td>
                            <td><%= decimalFormat.format(detail.getGiaBan()) %> đ</td>
                            <td><%= detail.getSoLuong() %></td>
                            <td><%= decimalFormat.format(detail.getThanhTien()) %> đ</td>
                        </tr>
                    <% } %>
                </tbody>
                <tfoot>
                    <tr class="total-row">
                        <td colspan="4" style="text-align: right;">TỔNG THANH TOÁN:</td>
                        <td style="text-align: right;"><%= decimalFormat.format(orderHeader.getTongTien()) %> đ</td>
                    </tr>
                </tfoot>
            </table>
        </div>
        
        <div style="text-align: center; margin-top: 40px;">
            <a href="donhang.jsp" class="btn-detail">Quay lại Lịch Sử Đơn Hàng</a>
        </div>
    </main>

  </body>
</html>