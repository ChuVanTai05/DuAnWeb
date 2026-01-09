package controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import model.CartItem;
import model.User;

@WebServlet("/CartServlet")
public class CartServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Định nghĩa các hằng số URL để đồng bộ hóa
    private static final String LOGIN_PAGE = "/login_register/login.jsp";
    private static final String CART_PAGE = "/giohang.jsp";
    private static final String CHECKOUT_PAGE = "/thanhtoan.jsp"; // Đồng bộ với trang thanh toán
    private static final String INDEX_PAGE = "/index.jsp";
    
    /**
     * Kiểm tra trạng thái đăng nhập. Nếu chưa đăng nhập, chuyển hướng đến trang login.
     * Trả về true nếu đã đăng nhập, false nếu chưa.
     */
    private boolean checkLoginAndRedirect(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        
        HttpSession session = request.getSession(false); 
        // Kiểm tra user session key "user"
        Object user = (session != null) ? session.getAttribute("user") : null;

        if (user == null) {
            session.setAttribute("authMessage", "Vui lòng đăng nhập để thực hiện chức năng này."); 
            response.sendRedirect(request.getContextPath() + LOGIN_PAGE);
            return false; // Chưa đăng nhập, đã chuyển hướng
        }
        return true; // Đã đăng nhập
    }


    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // BƯỚC 1: KIỂM TRA ĐĂNG NHẬP
        if (!checkLoginAndRedirect(request, response)) {
            return; 
        }
        
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");

        if (action != null) { 
            if (action.equals("add")) {
                themVaoGio(request, response);
            } else if (action.equals("addAndCheckout")) {
                // Xử lý action MUA NGAY (Thêm vào giỏ và chuyển đến thanh toán)
                themVaoGioVaThanhToan(request, response); 
            } else {
                response.sendRedirect(request.getContextPath() + INDEX_PAGE);
            }
        } else {
            response.sendRedirect(request.getContextPath() + INDEX_PAGE);
        }
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // BƯỚC 1: KIỂM TRA ĐĂNG NHẬP
        if (!checkLoginAndRedirect(request, response)) {
            return; 
        }

        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");

        if (action != null && action.equals("remove")) {
            xoaKhoiGio(request, response);
        } else {
            // Mặc định truy cập GET sẽ chuyển về trang giỏ hàng
            response.sendRedirect(request.getContextPath() + CART_PAGE);
        }
    }


    /**
     * Logic THÊM sản phẩm vào giỏ hàng (action="add").
     * Kết thúc bằng việc chuyển hướng về trang trước đó.
     */
    private void themVaoGio(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // 1. Lấy thông tin sản phẩm từ form
        String maSanPham = request.getParameter("maSanPham");
        String tenSanPham = request.getParameter("tenSanPham");
        String anh = request.getParameter("anh"); 
        
        double gia = 0;
        try {
            String giaStr = request.getParameter("gia");
            if (giaStr != null) {
                gia = Double.parseDouble(giaStr);
            }
        } catch (NumberFormatException e) { }
        
        int soLuong = 1; 
        try {
            String soLuongStr = request.getParameter("soLuong");
            if (soLuongStr != null) {
                soLuong = Integer.parseInt(soLuongStr);
            }
            if (soLuong <= 0) soLuong = 1;
        } catch (NumberFormatException e) { }

        // 2. Lấy Session và Giỏ hàng (key "cart")
        HttpSession session = request.getSession(); 
        List<CartItem> gioHang = (List<CartItem>) session.getAttribute("cart"); 

        if (gioHang == null) {
            gioHang = new ArrayList<>();
            session.setAttribute("cart", gioHang);
        }

        // 3. Kiểm tra sản phẩm đã tồn tại trong giỏ chưa
        boolean found = false;
        for (CartItem item : gioHang) {
            if (item.getMaSanPham().equals(maSanPham)) {
                item.tangSoLuong(soLuong);
                found = true;
                break;
            }
        }

        if (!found) {
            CartItem newItem = new CartItem(maSanPham, tenSanPham, gia, soLuong,anh);
            gioHang.add(newItem);
        }

        // 4. Lưu thông báo (key "cartMessage") và chuyển hướng
        session.setAttribute("cartMessage", "Sản phẩm **" + tenSanPham + "** đã được thêm vào giỏ hàng!");
        
        String referer = request.getHeader("referer");
        if (referer != null && !referer.isEmpty()) {
            response.sendRedirect(referer); 
        } else {
            response.sendRedirect(request.getContextPath() + CART_PAGE); 
        }
    }
    
    /**
     * Logic MUA NGAY (action="addAndCheckout").
     * Thêm sản phẩm vào giỏ hàng và chuyển hướng đến trang THANH TOÁN.
     */
    private void themVaoGioVaThanhToan(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // 1. Lấy thông tin sản phẩm
        String maSanPham = request.getParameter("maSanPham");
        String tenSanPham = request.getParameter("tenSanPham"); 
        String anh = request.getParameter("anh");
        
        double gia = 0;
        try {
            String giaStr = request.getParameter("gia");
            if (giaStr != null) {
                gia = Double.parseDouble(giaStr);
            }
        } catch (NumberFormatException e) { }
        
        int soLuong = 1; 
        try {
            String soLuongStr = request.getParameter("soLuong");
            if (soLuongStr != null) {
                soLuong = Integer.parseInt(soLuongStr);
            }
            if (soLuong <= 0) soLuong = 1;
        } catch (NumberFormatException e) { }

        // 2. Lấy Session và Giỏ hàng
        HttpSession session = request.getSession(); 
        List<CartItem> gioHang = (List<CartItem>) session.getAttribute("cart"); 

        if (gioHang == null) {
            gioHang = new ArrayList<>();
            session.setAttribute("cart", gioHang);
        }
        
        // 3. Thực hiện thêm/cập nhật giỏ hàng
        boolean found = false;
        for (CartItem item : gioHang) {
            if (item.getMaSanPham().equals(maSanPham)) {
                item.tangSoLuong(soLuong);
                found = true;
                break;
            }
        }

        if (!found) {
            CartItem newItem = new CartItem(maSanPham, tenSanPham, gia, soLuong,anh); 
            gioHang.add(newItem);
        }
        
        // 4. Chuyển hướng đến trang Thanh Toán
        response.sendRedirect(request.getContextPath() + CHECKOUT_PAGE); 
    }


    /**
     * Logic XÓA sản phẩm khỏi giỏ hàng (action="remove").
     */
    private void xoaKhoiGio(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String maSanPham = request.getParameter("maSanPham");
        HttpSession session = request.getSession();
        List<CartItem> gioHang = (List<CartItem>) session.getAttribute("cart"); // key "cart"

        if (gioHang != null && maSanPham != null) {
            Iterator<CartItem> iterator = gioHang.iterator();
            while (iterator.hasNext()) {
                CartItem item = iterator.next();
                if (item.getMaSanPham().equals(maSanPham)) {
                    iterator.remove(); 
                    break;
                }
            }
        }
        
        // Chuyển hướng người dùng về trang giỏ hàng
        response.sendRedirect(request.getContextPath() + CART_PAGE);
    }
}