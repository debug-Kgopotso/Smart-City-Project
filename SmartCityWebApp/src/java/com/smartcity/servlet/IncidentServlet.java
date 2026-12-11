package com.smartcity.servlet;

import ejb.model.Incident;
import ejb.model.User;
import ejb.service.IncidentService;
import ejb.service.UserService;
import javax.ejb.EJB;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.*;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.util.UUID;

@WebServlet("/incident/*")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024 * 2,
        maxFileSize = 1024 * 1024 * 10,
        maxRequestSize = 1024 * 1024 * 50
)
public class IncidentServlet extends HttpServlet {

    @EJB
    private IncidentService incidentService;

    @EJB
    private UserService userService;

    private static final String UPLOAD_DIR = "uploads";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String path = request.getPathInfo();
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("../login.jsp");
            return;
        }

        if ("/report".equals(path)) {
            handleReportIncident(request, response, user);
        } else if ("/update".equals(path)) {
            handleUpdateIncident(request, response, user);
        } else if ("/assign".equals(path)) {
            handleAssignIncident(request, response, user);
        }
    }

    private void handleReportIncident(HttpServletRequest request, HttpServletResponse response, User user)
            throws ServletException, IOException {

        String title = request.getParameter("title");
        String description = request.getParameter("description");
        String category = request.getParameter("category");
        String priority = request.getParameter("priority");
        String address = request.getParameter("address");
        String latitude = request.getParameter("latitude");
        String longitude = request.getParameter("longitude");

        Incident incident = new Incident();
        incident.setUser(user);
        incident.setTitle(title);
        incident.setDescription(description);
        incident.setCategory(category);
        incident.setPriority(priority != null ? priority : "medium");
        incident.setAddress(address);

        if (latitude != null && !latitude.isEmpty()) {
            incident.setLatitude(Double.parseDouble(latitude));
        }
        if (longitude != null && !longitude.isEmpty()) {
            incident.setLongitude(Double.parseDouble(longitude));
        }

        // Handle image upload
        Part filePart = request.getPart("image");
        String fileName = null;
        if (filePart != null && filePart.getSize() > 0) {
            fileName = uploadFile(request, filePart);
            incident.setImagePath(fileName);
        }

        incidentService.createIncident(incident);
        response.sendRedirect("citizen_my_incidents.jsp?success=1");
    }

    private void handleUpdateIncident(HttpServletRequest request, HttpServletResponse response, User user)
            throws IOException {

        String incidentId = request.getParameter("incidentId");
        String status = request.getParameter("status");
        String notes = request.getParameter("notes");

        if (incidentId == null || status == null) {
            response.sendRedirect("error_400.jsp");
            return;
        }

        Long id = Long.parseLong(incidentId);
        incidentService.updateIncidentStatus(id, status, null);

        if (notes != null && !notes.isEmpty()) {
            incidentService.updateResolutionNotes(id, notes);
        }

        response.sendRedirect("worker_assigned_incidents.jsp?success=1");
    }

    private void handleAssignIncident(HttpServletRequest request, HttpServletResponse response, User user)
            throws IOException {

        String incidentId = request.getParameter("incidentId");
        String workerId = request.getParameter("workerId");

        if (incidentId == null || workerId == null) {
            response.sendRedirect("error_400.jsp");
            return;
        }

        Long id = Long.parseLong(incidentId);
        Long worker = Long.parseLong(workerId);
        User assignedTo = userService.findUserById(worker);

        incidentService.updateIncidentStatus(id, "assigned", assignedTo);
        response.sendRedirect("admin_all_incidents.jsp?success=1");
    }

    private String uploadFile(HttpServletRequest request, Part filePart) throws IOException {
        // Get the real path using ServletContext from request
        String applicationPath = request.getServletContext().getRealPath("");
        String uploadFolderPath = applicationPath + File.separator + UPLOAD_DIR;

        File uploadFolder = new File(uploadFolderPath);
        if (!uploadFolder.exists()) {
            uploadFolder.mkdirs();
        }

        String fileName = UUID.randomUUID().toString() + "_"
                + Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
        String filePath = uploadFolderPath + File.separator + fileName;

        try (InputStream input = filePart.getInputStream()) {
            Files.copy(input, Paths.get(filePath), StandardCopyOption.REPLACE_EXISTING);
        }

        return UPLOAD_DIR + "/" + fileName;
    }
}