<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*" %>
<%@ page import="model.Product" %>
<%@ page import="dao.ProductDAO" %>
<%@ page import="java.text.DecimalFormat" %>

<html>
<head>
    <meta charset="UTF-8">
    <title>Danh sách sản phẩm</title>
    <!-- Tích hợp Bootstrap 5 qua CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f4f6f9;
            padding-top: 40px;
        }
        .table-wrapper {
            background: #ffffff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
    </style>
</head>
<body>

<div class="container">
    <div class="table-wrapper">
        <h2 class="text-center text-primary fw-bold mb-4">QUẢN LÝ SẢN PHẨM</h2>

        <!-- Nút thêm sản phẩm đẩy sang góc phải -->
        <div class="d-flex justify-content-end mb-3">
            <a href="addProduct.jsp" class="btn btn-success shadow-sm">
                + Thêm Sản Phẩm Mới
            </a>
        </div>

        <%
        ProductDAO dao = new ProductDAO();
        List<Product> list = dao.getAll();
        
        // Trình định dạng tiền tệ Việt Nam
        DecimalFormat formatter = new DecimalFormat("###,###,### VNĐ");

        if (list == null || list.isEmpty()) {
        %>
            <div class="alert alert-warning text-center" role="alert">
                Hiện tại chưa có sản phẩm nào trong cơ sở dữ liệu.
            </div>
        <%
        } else {
        %>

        <table class="table table-striped table-hover table-bordered align-middle text-center">
            <thead class="table-dark">
                <tr>
                    <th width="10%">ID</th>
                    <th width="40%">Tên Sản Phẩm</th>
                    <th width="25%">Giá</th>
                    <th width="25%">Chức Năng</th>
                </tr>
            </thead>
            <tbody>
                <%
                for(Product p : list){
                %>
                <tr>
                    <td class="fw-bold"><%=p.getId()%></td>
                    <td class="text-start"><%=p.getName()%></td>
                    <td class="text-danger fw-bold"><%=formatter.format(p.getPrice())%></td>
                    <td>
                        <a href="edit?id=<%=p.getId()%>" class="btn btn-warning btn-sm shadow-sm">Sửa</a>
                        <a href="delete?id=<%=p.getId()%>" class="btn btn-danger btn-sm shadow-sm" onclick="return confirm('Bạn có chắc chắn muốn xóa sản phẩm này không?')">Xóa</a>
                    </td>
                </tr>
                <%
                }
                %>
            </tbody>
        </table>

        <%
        }
        %>
    </div>
</div>

<!-- Script của Bootstrap -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>