package controller;

import java.io.IOException;
import java.util.List;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import model.Sanpham;
import DAO.SanphamDAO;

@WebServlet("/sanpham") 
public class SanphamServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    private SanphamDAO dao; // Đối tượng DAO để thao tác với CSDL

    // Hàm khởi tạo Servlet, chạy 1 lần khi server khởi động
    @Override
    public void init() throws ServletException {
    	
    	// Tạo đối tượng DAO để dùng cho các hàm GET/POST
    	dao = new SanphamDAO(); 
    }

    // Xử lý các yêu cầu GET (ví dụ: hiển thị danh sách, xóa sản phẩm)
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Cài đặt UTF-8 để hiển thị tiếng Việt
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");
        response.setCharacterEncoding("UTF-8");
        
        // Lấy hành động 
        String action = request.getParameter("action"); 
        
        // Biến lưu thông báo cho người dùng
        String message = ""; 
        
        // Danh sách sản phẩm
        List<Sanpham> list = null; 

        try {
            //  hiển thị danh sách sản phẩm
            if (action == null || action.isEmpty()) {
                list = dao.getAll();
            }
            // Nếu có hành động xóa
            else if ("delete".equals(action)) {
            	
            	// Lấy mã sản phẩm cần xóa
                String maSP = request.getParameter("maSP"); 
                
                // Gọi hàm xóa trong DAO
                boolean success = dao.delete(maSP); 
                message = success ? "✅ Xóa sản phẩm thành công!" : "❌ Xóa sản phẩm thất bại!";
                list = dao.getAll(); 
            }
            else {
                list = dao.getAll();
            }

            // Gửi dữ liệu sang JSP để hiển thị
            request.setAttribute("list", list);     
            request.setAttribute("message", message); 
            RequestDispatcher rd = request.getRequestDispatcher("admin.jsp");
            
            // Chuyển hướng đến trang admin.jsp
            rd.forward(request, response); 

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("message", "⚠️ Lỗi xử lý yêu cầu: " + e.getMessage());
            request.getRequestDispatcher("admin.jsp").forward(request, response);
        }
    }

    // Xử lý các yêu cầu thêm mới, cập nhật sản phẩm
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Thiết lập mã hóa UTF-8
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        // Lấy dữ liệu từ form trong JSP gửi lên
        String action = request.getParameter("action");
        String maSP = request.getParameter("maSP");
        String tenSP = request.getParameter("tenSP");
        String soluongStr = request.getParameter("soluong");
        String giaStr = request.getParameter("gia");
        String chitiet = request.getParameter("chitiet");
        String anh = request.getParameter("anh");
        
        // Thông báo kết quả
        String message = ""; 

        try {
            // Ép kiểu dữ liệu số
            int soluong = Integer.parseInt(soluongStr);
            double gia = Double.parseDouble(giaStr);

            // Tạo đối tượng sản phẩm từ dữ liệu form
            Sanpham sp = new Sanpham(maSP, tenSP, soluong, gia, chitiet, anh);
            boolean success = false;

            // Thêm mới sản phẩm
            if ("add".equals(action)) {
                success = dao.insert(sp);
                message = success ? "✅ Thêm sản phẩm thành công!" : "❌ Thêm sản phẩm thất bại!";
            }
            // Cập nhật sản phẩm
            else if ("update".equals(action)) {
                success = dao.update(sp);
                message = success ? "✏️ Cập nhật sản phẩm thành công!" : "❌ Cập nhật sản phẩm thất bại!";
            }

            // Sau khi thêm/sửa hiển thị lại danh sách
            List<Sanpham> list = dao.getAll();
            request.setAttribute("list", list);
            request.setAttribute("message", message);
            RequestDispatcher rd = request.getRequestDispatcher("admin.jsp");
            rd.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("message", "⚠️ Lỗi xử lý: " + e.getMessage());
            request.setAttribute("list", dao.getAll());
            request.getRequestDispatcher("admin.jsp").forward(request, response);
        }
    }
}
