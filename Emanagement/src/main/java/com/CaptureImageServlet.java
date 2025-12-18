package com;

import com.github.sarxos.webcam.Webcam;
import com.github.sarxos.webcam.WebcamResolution;

import javax.imageio.ImageIO;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.awt.image.BufferedImage;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.util.Base64;

@WebServlet("/capture")
public class CaptureImageServlet extends HttpServlet {

    private Webcam webcam;

    @Override
    public void init() throws ServletException {
        webcam = Webcam.getDefault();
        webcam.setViewSize(WebcamResolution.VGA.getSize());
        webcam.open();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("text/html");

        try {
            // Convert the live video feed image to a base64-encoded string
            BufferedImage image = webcam.getImage();
            ByteArrayOutputStream outputStream = new ByteArrayOutputStream();
            ImageIO.write(image, "jpg", outputStream);
            String base64Image = Base64.getEncoder().encodeToString(outputStream.toByteArray());

            // Display the live video feed and a button to capture the image
            resp.getWriter().println("<html>");
            resp.getWriter().println("<head><title>Live Capture</title></head>");
            resp.getWriter().println("<body>");
            resp.getWriter().println("<h1>Live Capture</h1>");
            resp.getWriter().println("<img id=\"liveImage\" src=\"data:image/jpeg;base64," + base64Image + "\"/>");
            resp.getWriter().println("<br/><button id=\"captureButton\">Capture Image</button>");
            resp.getWriter().println("<script>");
            resp.getWriter().println("document.getElementById('captureButton').addEventListener('click', function() {");
            resp.getWriter().println("  fetch('/capture')");
            resp.getWriter().println("    .then(response => response.blob())");
            resp.getWriter().println("    .then(blob => {");
            resp.getWriter().println("      const url = window.URL.createObjectURL(blob);");
            resp.getWriter().println("      document.getElementById('liveImage').src = url;");
            resp.getWriter().println("    })");
            resp.getWriter().println("    .catch(error => console.error('There was a problem with the fetch operation:', error));");
            resp.getWriter().println("});");
            resp.getWriter().println("</script>");
            resp.getWriter().println("</body>");
            resp.getWriter().println("</html>");

        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void destroy() {
        webcam.close();
    }
}
