<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!-- Gắn Bootstrap và Font Awesome -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

<style>
  body {
    background-color: #f4f7fa;
    padding: 20px;
    padding-top: 150px;
  }

  .system-container {
    background-color: #ffffff;
    border-radius: 0.5rem;
    box-shadow: 0 4px 12px rgba(0,0,0,0.05);
    padding: 2.5rem;
    max-width: 1000px;
    margin: auto;
    animation: hienRa 0.5s ease;
  }

  @keyframes hienRa {
    from {opacity: 0; transform: translateY(10px);}
    to {opacity: 1; transform: translateY(0);}
  }

  .map-section {
    border: 1px solid #ddd;
    border-radius: 8px;
    overflow: hidden;
    margin-bottom: 20px;
  }

  .branch-list {
    list-style: none; 
    padding-left: 0;
    margin-bottom: 20px;
  }

  .branch-list-item {
    padding: 5px 0;
    margin-left: 15px; 
  }

  .branch-header {
    font-weight: bold;
    color: #007bff;
    margin-top: 15px;
    margin-bottom: 5px;
  }

  .direct-info i {
    margin-right: 10px;
    color: #007bff;
  }

  .direct-info p {
    margin-bottom: 8px;
  }
</style>

<main class="container">
  <div class="system-container">
    <div class="row">
      <!-- CỘT TRÁI: BẢN ĐỒ -->
      <div class="col-12 col-lg-6 d-flex flex-column">
        <h3 class="mb-3 text-secondary">
          <i class="fas fa-map-marker-alt"></i> Bản đồ chi nhánh Sport
        </h3>
        <div class="map-section flex-grow-1">
          <iframe 
            src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d1566.059536860582!2d105.9355974431738!3d21.003125455131723!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3135a8cd9f336d91%3A0x90416b7b2289202e!2zS8O9IFTDumMgWMOhIEI0!5e0!3m2!1svi!2s!4v1762424646837!5m2!1svi!2s" 
                        width="100%" 
            width="100%" height="450" style="border:0;" allowfullscreen loading="lazy">
          </iframe>
        </div>
      </div>

      <!-- CỘT PHẢI: THÔNG TIN LIÊN HỆ -->
      <div class="col-12 col-lg-6">
        <h3 class="mb-3 text-secondary">
          <i class="fas fa-store"></i> Hệ thống văn phòng
        </h3>

        <div class="mt-5 pt-3 border-top direct-info">
          <h5 class="text-dark">Thông tin liên hệ chung</h5>
          <p><i class="fas fa-map-marker-alt text-primary"></i> KTX B4</p>
          <p><i class="fas fa-phone text-primary"></i> 0375536732</p>
          <p><i class="fas fa-envelope-open-text text-primary"></i> cskh@sport.com</p>
        </div>
      </div>
    </div>
  </div>
</main>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
