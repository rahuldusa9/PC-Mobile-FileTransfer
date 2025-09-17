package mypackage;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.io.PrintWriter;
import java.net.InetAddress;
import java.net.NetworkInterface;
import java.util.Enumeration;

@WebServlet("/ip")
public class IpServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        out.println("<h2>PC ↔ Mobile File Transfer</h2>");
        out.println("<p><b>Server running on:</b></p>");

        try {
            Enumeration<NetworkInterface> interfaces = NetworkInterface.getNetworkInterfaces();
            while (interfaces.hasMoreElements()) {
                NetworkInterface ni = interfaces.nextElement();
                Enumeration<InetAddress> addresses = ni.getInetAddresses();
                while (addresses.hasMoreElements()) {
                    InetAddress addr = addresses.nextElement();
                    // Only show IPv4 private addresses (skip loopback, IPv6)
                    if (!addr.isLoopbackAddress() && addr.getHostAddress().matches("\\d+\\.\\d+\\.\\d+\\.\\d+")) {
                        out.println("<p>http://" + addr.getHostAddress() + ":8080/YourApp/</p>");
                    }
                }
            }
        } catch (Exception e) {
            out.println("<p>Error finding IP: " + e.getMessage() + "</p>");
        }
    }
}
