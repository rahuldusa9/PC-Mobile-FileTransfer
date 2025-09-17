package mypackage;

import java.io.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/upload")
@MultipartConfig
public class UploadServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Part filePart = request.getPart("file");
        String fileName = filePart.getSubmittedFileName();

        // Save path: inside "uploads" folder of webapp
        String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
        File dir = new File(uploadPath);
        if (!dir.exists()) dir.mkdir();

        File file = new File(uploadPath, fileName);

        try (FileOutputStream fos = new FileOutputStream(file);
             InputStream is = filePart.getInputStream()) {

            byte[] buffer = new byte[1024];
            int bytesRead;
            while ((bytesRead = is.read(buffer)) != -1) {
                fos.write(buffer, 0, bytesRead);
            }
        }

        // --- Show confirmation with countdown ---
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();
        out.println("<!DOCTYPE html>");
        out.println("<html><head><title>Upload Successful</title>");
        out.println("<style>");
        out.println("body{ font-family:'Segoe UI', Roboto; text-align:center; background: linear-gradient(135deg,#1f1c2c,#928dab); color:#fff; padding:50px;}");
        out.println(".message{ font-size:1.5rem; margin-bottom:20px; }");
        out.println(".countdown{ font-weight:bold; font-size:2rem; color:#00ffb3; }");
        out.println("</style>");
        out.println("<script>");
        out.println("let seconds = 5;");
        out.println("function countdown(){");
        out.println("  if(seconds <= 0){ window.location='index.jsp'; }");
        out.println("  else{ document.getElementById('count').innerText = seconds; seconds--; setTimeout(countdown,1000); }");
        out.println("}");
        out.println("window.onload = countdown;");
        out.println("</script>");
        out.println("</head><body>");
        out.println("<div class='message'>✅ File uploaded successfully: " + fileName + "</div>");
        out.println("<div>Redirecting back in <span class='countdown' id='count'>5</span> seconds...</div>");
        out.println("</body></html>");
    }
}
