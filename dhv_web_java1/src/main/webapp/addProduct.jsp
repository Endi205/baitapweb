<%@ page contentType="text/html;charset=UTF-8" %>

<html>
<head>
    <meta charset="UTF-8">
    <title>Thêm sản phẩm mới</title>
    <!-- Tích hợp Bootstrap 5 qua CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f4f6f9;
            padding-top: 50px;
        }
        .form-wrapper {
            background: #ffffff;
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            max-width: 500px; /* Giới hạn độ rộng của form cho cân đối */
            margin: auto;
        }
    </style>
</head>
<body>

<div class="container">
    <div class="form-wrapper">
        <h2 class="text-center text-success fw-bold mb-4">THÊM SẢN PHẨM</h2>

        <!-- Form gửi dữ liệu sang /add (AddProductServlet) -->
        <form action="add" method="post">
            
            <div class="mb-3">
                <label for="name" class="form-label fw-bold">Tên sản phẩm:</label>
                <input type="text" class="form-control" id="name" name="name" placeholder="Nhập tên sản phẩm..." required>
            </div>

            <div class="mb-4">
                <label for="price" class="form-label fw-bold">Giá (VNĐ):</label>
                <input type="number" step="0.01" class="form-control" id="price" name="price" placeholder="Ví dụ: 150000" required>
            </div>

            <!-- Các nút bấm -->
            <div class="d-grid gap-2 d-md-flex justify-content-md-center">
                <button type="submit" class="btn btn-success px-4 shadow-sm">
                    Lưu Sản Phẩm
                </button>
                <a href="products.jsp" class="btn btn-secondary px-4 shadow-sm">
                    Quay lại
                </a>
            </div>

        </form>
    </div>
</div>

<!-- Script của Bootstrap -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>