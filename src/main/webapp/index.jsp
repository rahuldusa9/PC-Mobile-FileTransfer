<%@ page import="java.net.*, java.util.*, java.io.File" %>
<%
    // === Find PC IP ===
    String ipAddress = "Not Found";
    try {
        Enumeration<NetworkInterface> interfaces = NetworkInterface.getNetworkInterfaces();
        while (interfaces.hasMoreElements()) {
            NetworkInterface ni = interfaces.nextElement();
            Enumeration<InetAddress> addresses = ni.getInetAddresses();
            while (addresses.hasMoreElements()) {
                InetAddress addr = addresses.nextElement();
                if (!addr.isLoopbackAddress() && addr.getHostAddress().matches("\\d+\\.\\d+\\.\\d+\\.\\d+")) {
                    ipAddress = addr.getHostAddress();
                }
            }
        }
    } catch (Exception e) {
        ipAddress = "Error: " + e.getMessage();
    }

    // === File listing ===
    String uploadPath = application.getRealPath("") + File.separator + "uploads";
    File dir = new File(uploadPath);
    if (!dir.exists()) dir.mkdir();
    File[] files = dir.listFiles();
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>PC to Mobile File Transfer</title>
    <style>
        body {
            margin: 0;
            font-family: "Segoe UI", Roboto, Arial, sans-serif;
            background: linear-gradient(135deg, #1f1c2c, #928dab);
            color: #fff;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }
        .container {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(12px);
            padding: 2rem;
            border-radius: 20px;
            width: 90%;
            max-width: 600px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.3);
        }
        h1 {
            text-align: center;
            margin-bottom: 1rem;
            font-size: 1.8rem;
            letter-spacing: 1px;
        }
        .ip-box {
            text-align: center;
            background: rgba(0,0,0,0.3);
            padding: 0.8rem;
            border-radius: 12px;
            font-weight: bold;
            margin-bottom: 1.5rem;
            color: #00ffb3;
            word-break: break-all;
            display: none; /* Hidden by default */
        }
        .toggle-btn {
            display: block;
            margin: 0 auto 1.5rem auto;
            padding: 0.6rem 1.2rem;
            border: none;
            border-radius: 12px;
            background: #00ffb3;
            color: #000;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
        }
        .toggle-btn:hover { background: #1affc6; }
        .upload-box { text-align: center; margin-bottom: 2rem; }
        input[type="file"] { display: none; }
        .custom-file-label {
            background: #00ffb3;
            color: #000;
            padding: 0.6rem 1.2rem;
            border-radius: 12px;
            cursor: pointer;
            font-weight: bold;
            transition: 0.3s;
        }
        .custom-file-label:hover { background: #1affc6; }
        ul { list-style: none; padding: 0; }
        li {
            margin: 0.5rem 0;
            padding: 0.6rem;
            background: rgba(255,255,255,0.1);
            border-radius: 10px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            transition: 0.3s;
        }
        li:hover { background: rgba(255,255,255,0.2); }
        a { color: #00ffb3; text-decoration: none; font-weight: bold; }
        a:hover { text-decoration: underline; }
    </style>
    <script>
        function toggleIP() {
            const ipBox = document.getElementById("ipBox");
            ipBox.style.display = ipBox.style.display === "none" ? "block" : "none";
        }
    </script>
</head>
<body>
<div class="container">
    <h1>PC to  Mobile File Transfer</h1>

    <!-- Toggle button -->
    <button class="toggle-btn" onclick="toggleIP()">Show / Hide PC IP</button>

    <!-- IP address box -->
    <div class="ip-box" id="ipBox">
        Access from mobile:<br>
        <code>http://<%= ipAddress %>:8080/<%= request.getContextPath().replace("/", "") %>/</code>
    </div>

    <!-- Upload Form -->
    <div class="upload-box">
        <form action="upload" method="post" enctype="multipart/form-data">
            <label class="custom-file-label">
                Choose File
                <input type="file" name="file" required onchange="this.form.submit()" />
            </label>
        </form>
    </div>

    <!-- Available Files -->
    <h3>Available Files</h3>
    <ul>
        <% if (files != null) {
            for (File f : files) { %>
                <li>
                    <span><%= f.getName() %></span>
                    <a href="download?file=<%= f.getName() %>">Download</a>
                </li>
        <% } } else { %>
            <li>No files uploaded yet.</li>
        <% } %>
    </ul>
</div>
</body>
</html>
