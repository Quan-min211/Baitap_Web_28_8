package murach.survey;

import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet; // Thêm import này
import javax.servlet.http.*;

import murach.business.User;

// Thêm annotation để khai báo servlet
@WebServlet("/survey")
public class SurveyServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {
        
        // Đặt encoding để xử lý tiếng Việt (nếu có)
        request.setCharacterEncoding("UTF-8");

        // Lấy các tham số từ request (dữ liệu form gửi lên)
        String firstName = request.getParameter("firstName");
        String lastName = request.getParameter("lastName");
        String email = request.getParameter("email");
        String birthDate = request.getParameter("birthDate");
        String heardFrom = request.getParameter("heardFrom");
        String wantsUpdates = request.getParameter("wantsUpdates");
        String contactVia = request.getParameter("contactVia");

        // Xử lý cho checkbox: nếu không được check, giá trị sẽ là null
        // Nếu được check, giá trị mặc định là "on". Ta chuyển nó thành "Yes" hoặc "No" cho dễ hiểu.
        if (wantsUpdates == null) {
            wantsUpdates = "No";
        } else {
            wantsUpdates = "Yes";
        }

        // Tạo một đối tượng User để lưu trữ thông tin
        User user = new User();
        user.setFirstName(firstName);
        user.setLastName(lastName);
        user.setEmail(email);
        user.setBirthDate(birthDate);
        user.setHeardFrom(heardFrom);
        user.setWantsUpdates(wantsUpdates);
        user.setContactVia(contactVia);

        // Lưu đối tượng user vào request scope để JSP có thể truy cập
        request.setAttribute("user", user);

        // Chuyển hướng request và response tới trang thanks.jsp
        String url = "/thanks.jsp";
        getServletContext()
                .getRequestDispatcher(url)
                .forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {
        // Nếu người dùng truy cập trực tiếp qua GET, cũng chuyển đến doPost
        doPost(request, response);
    }
}
