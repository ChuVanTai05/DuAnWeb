<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="model.User" %>
<%
User user = (User) session.getAttribute("user");
%>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Samba Sport - Đồ Thể Thao</title>
  <link rel="icon" href="img/logo.jpg" type="image/png" />
  <link href="https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css" rel="stylesheet" />
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet" />
  <link rel="stylesheet" href="./css/style.css" />
</head>

<body>
<div id="global-thongbao-cart" class="thongbao-cart-parent"></div>
  <!-- ===== HEADER ===== -->
  <header>
    <div class="dau">
      <!-- Logo thương hiệu -->
      <div class="logo">
        <img src="img/logo.jpg" alt="Ảnh logo" class="logo_thuonghieu">
        <span>SPORT</span>
      </div>

      <!-- Khu vực đăng nhập / đăng xuất -->
      <div class="user-actions">
        <% if (user == null) { %>
          <a href="<%=request.getContextPath()%>/login_register/login.jsp" class="btn-login">Đăng Nhập</a>
          <a href="<%=request.getContextPath()%>/login_register/register.jsp" class="btn-signup">Đăng Ký</a>
        <% } else { %>
          <span>Xin chào <strong><%= user.getFullname() %></strong></span>
          <a href="<%=request.getContextPath()%>/logout?action=logout" class="btn-signup">Đăng Xuất</a>
        <% } %>
      </div>
    </div>

    <!-- Menu chính -->
    <nav>
      <ul class="menu">
    <!-- Nhóm bên trái -->
    <li><a href="#" id="trangchu-link"><i class="bx bx-home"></i> Trang Chủ</a></li>
    <li><a href="#" id="sanpham-link" data-page="products.jsp"><i class="bx bx-store"></i> Sản Phẩm</a></li>

    <!-- Ô tìm kiếm ở giữa -->
    <li class="tim-kiem-duoi">
      <i class="bx bx-search"></i>
      <input type="text" id="timkiem" placeholder="Tìm sản phẩm..." />
      <button id="nut-tim">Tìm</button>
    </li>

    <!-- Nhóm bên phải -->   
    <li> <a href="#" id="giohang-link" data-page="giohang.jsp"><i class="bx bx-cart"></i> Giỏ hàng</a></li>
    <li> <a href="#" id="donhang-link" data-page="donhang.jsp"><i class="bx bx-receipt"></i>Đơn Hàng</a></li>
    <li> <a href="#" id="lienhe-link" data-page="lienhe.jsp"><i class="bx bx-headphone"></i> Liên Hệ</a></li>
  </ul>
</nav>

    </header>

    <!-- ===== NỘI DUNG CHÍNH ===== -->
    <main>
      <iframe id="khungNoiDung"></iframe>

      <div id="noiDungTrangChu">
        <!-- Trang chủ -->
        <section id="trangchu">
          <div class="noidung">
            <h1>THẾ GIỚI THỂ THAO ĐỈNH CAO</h1>
            <p>Cùng Samba Sport nâng tầm trải nghiệm của bạn</p>
            <button class="btn-xem">Xem Ngay</button>
          </div>
          <img src="img/anhnen.jpg" alt="Ảnh cửa hàng" class="anhnen" />
        </section>

        <!-- Danh mục -->
        <section id="loai">
          <h2>Danh mục sản phẩm</h2>
          <hr />
          <div class="khungloai">
            <div class="loai">
              <h3>Bóng Đá</h3>
              <img src="img/bongda.png" alt="Bóng Đá" />
            </div>
            <div class="loai">
              <h3>Gym - Yoga</h3>
              <img src="img/YOGA.jpg" alt="Gym - Yoga" />
            </div>
            <div class="loai">
              <h3>Chạy Bộ</h3>
              <img src="img/chaybo.jpg" alt="Chạy Bộ" />
            </div>
            <div class="loai">
              <h3>Cầu Lông</h3>
              <img src="img/caulong.jpg" alt="Cầu Lông" />
            </div>
          </div>
        </section>

    </main>

    <footer>
     <div class="footer-container">
        <!-- Cột 1 -->
        <div class="footer-col">
          <h3>Hệ thống phân phối chính hãng</h3>
          <p>Hệ thống cửa hàng của Sport:</p>
          <a href="https://sport.com/cuahang" target="_blank">
            https://sport.com/cuahang
          </a>
          <p>Hotline: 0375536732</p>
          <p>Email: cskh@sport.com</p>
        </div>

        <!-- Cột 2 -->
        <div class="footer-col">
          <h3>Thông tin Shop</h3>
          <p>Shop Sport Việt Nam</p>
          <p>Địa chỉ: KTX B4, Học Viện Nông Nghiệp Việt Nam</p>
          <p>Đăng ký lần đầu: 10/05/2025</p>
          <p>Đăng ký thay đổi lần 4: 31/08/2025</p>
          <p>MST: 0123456</p>
        </div>

        <!-- Cột 3 -->
        <div class="footer-col">
          <h3>Kết nối</h3>
          <div class="social-icons">
            <a href="https://www.facebook.com/t.tam290825?locale=vi_VN"><i class="bx bxl-facebook"></i></a>
            <a href="https://github.com/"><i class="bx bxl-github"></i></a>
            <a href="0375536732"><i class="bx bx-phone"></i></a>
          </div>
        </div>
      </div>

      <div class="footer-bottom">
        <p>&copy; 2010-2025 Sport. All rights reserved.</p>
      </div>
    </footer>
    <script src="./javascript/script.js"></script>
  </body>
  
</html>
