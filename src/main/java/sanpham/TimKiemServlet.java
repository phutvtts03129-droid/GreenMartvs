package sanpham;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/tim-kiem")
public class TimKiemServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest req,
                         HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        String q = req.getParameter("q");

        if (q == null) {
            q = "";
        }

        q = q.trim();

        SanPhamDAO dao = new SanPhamDAO();

        List<SanPham> danhSach = dao.timKiemSanPham(q);

        req.setAttribute("tuKhoa", q);
        req.setAttribute("danhSachSanPham", danhSach);

        req.getRequestDispatcher("/home/tim-kiem.jsp")
           .forward(req, resp);
    }
}