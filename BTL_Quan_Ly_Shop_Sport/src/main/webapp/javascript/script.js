// 1. CHUYỂN TRANG
const iframe = document.getElementById("khungNoiDung");
const linkTrangChu = document.getElementById("trangchu-link");
const linkSanPham = document.getElementById("sanpham-link");
const linkGioHang = document.getElementById("giohang-link");
const linkDonHang = document.getElementById("donhang-link");
const linkLienHe = document.getElementById("lienhe-link");
const noiDungTrangChu = document.getElementById("noiDungTrangChu");

// Ẩn iframe ban đầu
iframe.style.display = "none";

// ==== Trang chủ ====
linkTrangChu.addEventListener("click", (e) => {
  
	// Ngăn không cho trình duyệt load lại trang
	e.preventDefault(); 
  
  // Hiện nội dung trang chủ
  noiDungTrangChu.style.display = "block";
  
  // Ẩn iframe
  iframe.style.display = "none";
});

// ==== Sản phẩm ====
linkSanPham.addEventListener("click", (e) => {
  e.preventDefault();
  noiDungTrangChu.style.display = "none";
  iframe.style.display = "block";
  iframe.src = "products.jsp";
});

// ==== Giỏ hàng ====
linkGioHang.addEventListener("click", (e) => {
  e.preventDefault();
  noiDungTrangChu.style.display = "none";
  iframe.style.display = "block";
  iframe.src = "giohang.jsp";
});

// ==== Đơn Hàng ====
linkDonHang.addEventListener("click", (e) => {
  e.preventDefault();
  noiDungTrangChu.style.display = "none";
  iframe.style.display = "block";
  iframe.src = "donhang.jsp";
});

// ==== Liên hệ ====
linkLienHe.addEventListener("click", (e) => {
  e.preventDefault();
  noiDungTrangChu.style.display = "none";
  iframe.style.display = "block";
  iframe.src = "lienhe.jsp";
});

// 2. TÌM KIẾM SẢN PHẨM
const searchBox = document.getElementById("timkiem");
const searchBtn = document.getElementById("nut-tim");

function highlightProducts(products, keyword) {
	
	// Biến kiểm tra có tìm thấy sản phẩm không
  	let found = false;
  products.forEach((p) => {
    const nameEl = p.querySelector(".tensp, .product-name");
    if (!nameEl) return;
	
	// Chuyển tên sang chữ thường để so sánh
    const name = nameEl.textContent.toLowerCase();
	
	// Nếu tên chứa từ khóa
    if (name.includes(keyword)) {
		
	// Viền đỏ để nổi bật
      p.style.border = "2px solid red";
	  
	  // Cuộn đến sản phẩm
      p.scrollIntoView({ behavior: "smooth", block: "center" });
      found = true;
    } else {
      p.style.border = "1px solid #e5e7eb"; // reset về mặc định
    }
  });
  return found;
}

searchBtn.addEventListener("click", () => {
  const keyword = searchBox.value.trim().toLowerCase();
  if (!keyword) return alert("Vui lòng nhập tên sản phẩm cần tìm!");

  const foundHome = highlightProducts(
    document.querySelectorAll(".sp"),
    keyword
  );

  if (iframe.style.display === "block") {
    const iframeDoc = iframe.contentDocument || iframe.contentWindow.document;
    if (iframeDoc) {
      const foundIframe = highlightProducts(
        iframeDoc.querySelectorAll(".sp, .product"),
        keyword
      );
      if (!foundHome && !foundIframe) alert("Không tìm thấy sản phẩm!");
      return;
    }
  }

  if (!foundHome) alert("Không tìm thấy sản phẩm!");
});


// 3. XỬ LÝ THÔNG BÁO TỪ IFRAME (ĐÃ THÊM)
const globalThongBao = document.getElementById("global-thongbao-cart");

// Lắng nghe thông điệp từ iframe
window.addEventListener('message', (event) => {
    // Chỉ xử lý thông điệp có type là 'cartUpdate'
    if (event.data && event.data.type === 'cartUpdate' && event.data.message) {
        
        // 1. Điền nội dung thông báo
        globalThongBao.innerHTML = `<i class='bx bx-check-circle'></i> ${event.data.message}`;
        
        // 2. Hiển thị thông báo bằng class (sử dụng CSS position: fixed và z-index cao)
        globalThongBao.style.display = "block"; // Bắt đầu hiện (cho transition)
        setTimeout(() => {
             globalThongBao.classList.add('show');
        }, 10); // Đảm bảo CSS display: block được áp dụng trước

        // 3. Thiết lập thời gian tự động ẩn (3 giây hiển thị + 0.5 giây transition)
        setTimeout(() => {
            globalThongBao.classList.remove('show');
            
            // Ẩn hoàn toàn (display: none) sau khi hiệu ứng mờ dần hoàn thành (0.5s)
            setTimeout(() => {
                globalThongBao.style.display = "none";
            }, 500); 
        }, 3000); 
    }
}, false);

// render lần đầu
renderCart();