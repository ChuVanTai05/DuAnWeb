package controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import DAO.OrderDAO;
import model.CartItem;
import model.Order;
import model.OrderDetail;
import model.User;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
    	request.setCharacterEncoding("UTF-8");
    	response.setContentType("text/html;charset=UTF-8");
    	response.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        // Giỏ hàng chứa List<CartItem> (theo cấu trúc mới)
        List<CartItem> cartList = (List<CartItem>) session.getAttribute("cart"); 

        // 1. Kiểm tra lại điều kiện (Bảo mật)
        if (user == null || cartList == null || cartList.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/giohang.jsp");
            return;
        }

        // 2. Lấy dữ liệu từ form
        String tenNguoiNhan = request.getParameter("tenNguoiNhan");
        String soDienThoai = request.getParameter("soDienThoai");
        String diaChiGiaoHang = request.getParameter("diaChiGiaoHang");
        String phuongThucThanhToan = request.getParameter("phuongThucThanhToan");
        String ghiChu = request.getParameter("ghiChu");
        double tongTien = 0;
        try {
            tongTien = Double.parseDouble(request.getParameter("tongTien")); 
        } catch (NumberFormatException e) {
            // Xử lý lỗi nếu tongTien không hợp lệ
            session.setAttribute("orderError", "Dữ liệu tổng tiền không hợp lệ.");
            response.sendRedirect(request.getContextPath() + "/thanhtoan.jsp");
            return;
        }
        
        // 3. Chuẩn bị Order Header
        Order orderHeader = new Order();
        // Dùng EmailNguoiDung để khớp với model/Order.java
        orderHeader.setEmailNguoiDung(user.getEmail()); 
        orderHeader.setTenNguoiNhan(tenNguoiNhan);
        orderHeader.setSoDienThoai(soDienThoai);
        orderHeader.setDiaChiGiaoHang(diaChiGiaoHang);
        orderHeader.setPhuongThucThanhToan(phuongThucThanhToan);
        orderHeader.setGhiChu(ghiChu);
        orderHeader.setTongTien(tongTien); 

        // 4. Chuẩn bị Order Details (SỬA LỖI BÁO ĐỎ: Truy cập trực tiếp thuộc tính CartItem)
        List<OrderDetail> orderDetails = new ArrayList<>();
        for (CartItem item : cartList) {
            OrderDetail detail = new OrderDetail();
            
            // SỬA LỖI: Truy cập trực tiếp item.getMaSanPham()
            detail.setMaSanPham(item.getMaSanPham()); 
            
            // SỬA LỖI: Truy cập trực tiếp item.getTenSanPham()
            detail.setTenSanPham(item.getTenSanPham()); 
            
            detail.setSoLuong(item.getSoLuong());
            
            // SỬA LỖI: Truy cập trực tiếp item.getGia()
            detail.setGiaBan(item.getGia());
            
            // Tính Thành Tiền (SỬA LỖI: Dùng getGia() )
            detail.setThanhTien(item.getSoLuong() * item.getGia()); 
            
            orderDetails.add(detail);
        }

        // 5. Gọi DAO để lưu vào CSDL
        OrderDAO orderDAO = new OrderDAO();
        boolean result = orderDAO.saveOrder(orderHeader, orderDetails);

        if (result) {
            // 6. Xử lý thành công
            session.removeAttribute("cart"); 
            
            session.setAttribute("orderSuccess", "Đơn hàng của bạn đã được đặt thành công!");
            response.sendRedirect(request.getContextPath() + "/donhang.jsp");
        } else {
            // 6. Xử lý thất bại
            session.setAttribute("orderError", "Đã xảy ra lỗi trong quá trình đặt hàng. Vui lòng thử lại.");
            response.sendRedirect(request.getContextPath() + "/thanhtoan.jsp");
        }
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
    	request.setCharacterEncoding("UTF-8");
    	response.setContentType("text/html;charset=UTF-8");
    	response.setCharacterEncoding("UTF-8");
        response.sendRedirect(request.getContextPath() + "/giohang.jsp");
    }
}