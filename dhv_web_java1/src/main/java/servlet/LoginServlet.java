package servlet;

import dao.UserDAO;
import util.PasswordUtil;
import util.RedirectUtil; // Import thêm tiện ích chuyển hướng

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        // Mã hóa mật khẩu người dùng nhập vào bằng cơ chế SHA-256
        String hash = PasswordUtil.hashPassword(password);

        UserDAO dao = new UserDAO();
        boolean check = dao.login(username, hash);

        if (check) {
            // Sử dụng RedirectUtil để tự động build URL chính xác cho cả Localhost và Proxy Codespaces
            response.sendRedirect(RedirectUtil.buildUrl(request, "products.jsp"));
        } else {
            response.getWriter().println("Sai tai khoan hoac mat khau");
        }
    }
}