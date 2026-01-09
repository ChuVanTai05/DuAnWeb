<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.*, model.Sanpham" %>

<%
    // ✅ Nếu không có danh sách sản phẩm (lần đầu mở trang) → tự động gọi servlet để load dữ liệu
    List<Sanpham> listCheck = (List<Sanpham>) request.getAttribute("list");
    if (listCheck == null) {
        response.sendRedirect("sanpham");
        return;
    }
%>

<html>
<head>
    <title>Quản Lý Sản Phẩm</title>
    <style>
        body {
            font-family: "Segoe UI", Arial, sans-serif;
            background: linear-gradient(to bottom, #E3F2FD, #BBDEFB);
            margin: 0;
            text-align: center;
        }

        /* ✅ Thanh tiêu đề + nút đăng xuất */
        .top-header {
            background: #1565C0;
            color: white;
            padding: 15px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .top-header h1 {
            margin: 0;
            font-size: 22px;
            font-weight: bold;
        }

        .logout-btn {
            background: #E53935;
            color: white;
            border: none;
            border-radius: 8px;
            padding: 10px 18px;
            font-size: 15px;
            cursor: pointer;
            transition: 0.3s;
        }

        .logout-btn:hover {
            background: #C62828;
            transform: scale(1.05);
        }

        h2 {
            color: #0D47A1;
            margin-top: 25px;
            font-size: 28px;
            font-weight: bold;
        }

        .main-box {
            background: #fff;
            display: inline-block;
            padding: 35px 60px;
            border-radius: 18px;
            box-shadow: 0 6px 18px rgba(0, 0, 0, 0.1);
            margin: 25px auto;
            width: 95%;
            max-width: 1600px;
            border-top: 6px solid #2196F3;
        }

        .top-buttons {
            margin-bottom: 15px;
        }

        .toggle-btn, .refresh-btn {
            background: #2196F3;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 8px;
            font-size: 15px;
            cursor: pointer;
            transition: 0.3s;
        }

        .refresh-btn {
            background: #9E9E9E;
            margin-left: 10px;
        }

        .toggle-btn:hover, .refresh-btn:hover {
            transform: scale(1.05);
            opacity: 0.9;
        }

        .form-box {
            background: #E3F2FD;
            margin: 20px auto;
            padding: 25px 30px;
            border-radius: 12px;
            width: 90%;
            max-width: 1300px;
            display: none;
            animation: fadeIn 0.4s ease;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-8px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px 30px;
            margin-bottom: 15px;
        }

        label {
            font-weight: bold;
            color: #1565C0;
            display: block;
            margin-bottom: 6px;
        }

        input, textarea {
            width: 100%;
            padding: 10px 12px;
            border: 1px solid #90CAF9;
            border-radius: 6px;
            background: #F0F7FF;
            font-size: 15px;
        }

        textarea {
            height: 90px;
            grid-column: span 2;
        }

        .short-input {
            width: 50%;
            margin: 0 auto;
        }

        .btn-box {
            text-align: center;
            margin-top: 10px;
        }

        button[name="action"] {
            padding: 9px 16px;
            border: none;
            border-radius: 8px;
            color: white;
            cursor: pointer;
            margin: 5px;
            font-size: 15px;
            transition: 0.3s;
        }

        button[value="add"] { background: #42A5F5; }
        button[value="update"] { background: #1E88E5; }

        button:hover {
            transform: scale(1.05);
            opacity: 0.9;
        }

        table {
            border-collapse: collapse;
            margin: 25px auto;
            width: 95%;
            background: white;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
            font-size: 15px;
        }

        th, td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: center;
            word-wrap: break-word;
        }

        th {
            background: #2196F3;
            color: white;
            font-size: 16px;
        }

        tr:hover { background: #E3F2FD; }

        img {
            width: 90px;
            height: 90px;
            border-radius: 8px;
            object-fit: cover;
        }

        .delete-link {
            color: red;
            text-decoration: none;
            font-weight: 600;
        }

        .delete-link:hover { text-decoration: underline; }
    </style>

    <script>
        function toggleForm() {
            const form = document.querySelector(".form-box");
            form.style.display = (form.style.display === "none" || form.style.display === "") ? "block" : "none";
        }

        function fillForm(maSP, tenSP, soLuong, gia, chiTiet, anh) {
            document.querySelector('[name=maSP]').value = maSP;
            document.querySelector('[name=tenSP]').value = tenSP;
            document.querySelector('[name=soluong]').value = soLuong;
            document.querySelector('[name=gia]').value = gia;
            document.querySelector('[name=chitiet]').value = chiTiet;
            document.querySelector('[name=anh]').value = anh;
            document.querySelector(".form-box").style.display = "block";
        }

        function clearForm() {
            document.querySelectorAll(".form-box input, .form-box textarea").forEach(el => el.value = "");
        }

        window.onload = function() {
            <% String msg = (String) request.getAttribute("message");
               if (msg != null && !msg.isEmpty()) { %>
                alert("<%= msg %>");
            <% } %>
        }
    </script>
</head>

<body>
    <!-- ✅ Thanh tiêu đề có nút Đăng xuất -->
    <div class="top-header">
        <h1>Trang Quản Lý Sản Phẩm</h1>
        <form action="index.jsp" method="get">
            <button type="submit" class="logout-btn">Đăng xuất</button>
        </form>
    </div>

    <h2>QUẢN LÝ SẢN PHẨM</h2>

    <div class="main-box">
        <div class="top-buttons">
            <button class="toggle-btn" onclick="toggleForm()">🛠 Cập nhật / Thêm sản phẩm</button>
            <button class="refresh-btn" onclick="clearForm()">🔄 Làm mới</button>
        </div>

        <!-- FORM NHẬP -->
        <div class="form-box">
            <form action="sanpham" method="post">
                <div class="form-grid">
                    <div>
                        <label>Mã sản phẩm</label>
                        <input name="maSP" placeholder="VD: SP01" required>
                    </div>
                    <div>
                        <label>Tên sản phẩm</label>
                        <input name="tenSP" placeholder="VD: Giày thể thao Nike" required>
                    </div>
                    <div>
                        <label>Số lượng</label>
                        <input name="soluong" type="number" min="1" placeholder="VD: 50" required>
                    </div>
                    <div>
                        <label>Giá</label>
                        <input name="gia" type="number" step="0.01" placeholder="VD: 200000" required>
                    </div>
                    <div style="grid-column: span 2;">
                        <label>Chi tiết</label>
                        <textarea name="chitiet" placeholder="Mô tả chi tiết sản phẩm..."></textarea>
                    </div>
                </div>
                <div class="short-input">
                    <label>Ảnh (tên file)</label>
                    <input name="anh" placeholder="VD: giay1.jpg" required>
                </div>

                <div class="btn-box">
                    <button name="action" value="add">➕ Thêm</button>
                    <button name="action" value="update">✏️ Sửa</button>
                </div>
            </form>
        </div>

        <!-- BẢNG DỮ LIỆU -->
        <table>
            <tr>
                <th>MÃ SP</th>
                <th>TÊN SP</th>
                <th>SỐ LƯỢNG</th>
                <th>GIÁ</th>
                <th>CHI TIẾT</th>
                <th>ẢNH</th>
                <th>THAO TÁC</th>
            </tr>

            <%
                List<Sanpham> list = (List<Sanpham>) request.getAttribute("list");
                if (list != null && !list.isEmpty()) {
                    for (Sanpham sp : list) {
            %>
            <tr onclick="fillForm('<%=sp.getMaSP()%>', '<%=sp.getTenSP()%>', '<%=sp.getSoluong()%>', '<%=sp.getGia()%>', '<%=sp.getChitiet()%>', '<%=sp.getAnh()%>')">
                <td><%=sp.getMaSP()%></td>
                <td><%=sp.getTenSP()%></td>
                <td><%=sp.getSoluong()%></td>
                <td><%=String.format("%,.0f", sp.getGia())%> đ</td>
                <td style="text-align:left;"><%=sp.getChitiet()%></td>
                <td><img src="<%= request.getContextPath() %>/<%= sp.getAnh() %>" alt="<%= sp.getTenSP() %>" width="100" height="100"></td>
                <td><a href="sanpham?action=delete&maSP=<%=sp.getMaSP()%>" class="delete-link"  onclick="return confirm('Bạn có chắc muốn xóa sản phẩm này không?');">❌ Xóa</a></td>
            </tr>
            <%
                    }
                } else {
            %>
            <tr><td colspan="7">Không có dữ liệu sản phẩm</td></tr>
            <% } %>
        </table>
    </div>
</body>
</html>
