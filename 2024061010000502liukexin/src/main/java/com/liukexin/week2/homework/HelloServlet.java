package main.java.com.liukexin.week2.homework;  // 包名适配你的姓名拼音

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.Date;

public class HelloServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // 设置响应编码，避免乱码
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        // 输出内容（已替换为你的姓名和学号）
        out.println("<html><body>");
        out.println("<h3>Name : Liu Kexin</h3>");  // 刘可欣的标准英文拼音
        out.println("<h3>ID : 2024061010000502</h3>");  // 你的真实学号
        out.println("<h3>Date and Time " + new Date() + "</h3>");
        out.println("</body></html>");
    }
}