<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="ejb.model.User" %>
<%@ page import="ejb.model.Incident" %>
<%@ page import="ejb.service.IncidentService" %>
<%@ page import="java.util.List" %>
<%@ page import="javax.naming.InitialContext" %>
<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    User user = (User) session.getAttribute("user");
    String fullName = user.getFullName();

    InitialContext ctx = new InitialContext();
    IncidentService incidentService = (IncidentService) ctx.lookup("java:global/SmartCityWebApp/IncidentService");
    List<Incident> incidents = incidentService.findIncidentsAssignedTo(user);
%>
<!DOCTYPE html>
<html>
    <head>
        <title>Assigned Incidents</title>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <style>
            * { margin: 0; padding: 0; box-sizing: border-box; }
            body { font-family: 'Segoe UI', Arial, sans-serif; background: #f8f9fa; }
            .header {
                background: white;
                padding: 20px 40px;
                display: flex;
                justify-content: space-between;
                align-items: center;
                border-bottom: 2px solid #e67e22;
                box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            }
            .header h1 { font-size: 24px; color: #2d2d2d; }
            .header h1 span { color: #e67e22; }
            .header-user { display: flex; align-items: center; gap: 20px; }
            .header-user a {
                color: #e67e22;
                text-decoration: none;
                padding: 8px 20px;
                border: 2px solid #e67e22;
                border-radius: 25px;
                font-weight: 600;
                transition: all 0.3s ease;
            }
            .header-user a:hover { background: #e67e22; color: white; }
            .container { max-width: 1200px; margin: 40px auto; padding: 0 20px; }
            .success-message {
                background: #eafaf1;
                color: #27ae60;
                padding: 12px;
                border-radius: 10px;
                margin-bottom: 20px;
                text-align: center;
                border-left: 4px solid #27ae60;
                display: <%= request.getParameter("success") != null ? "block" : "none"%>;
            }
            .incident-card {
                background: white;
                border-radius: 12px;
                padding: 20px;
                margin-bottom: 20px;
                border: 1px solid #f0f0f0;
                display: flex;
                gap: 20px;
                transition: all 0.3s ease;
            }
            .incident-card:hover { box-shadow: 0 4px 15px rgba(0,0,0,0.08); }
            .incident-image {
                width: 150px;
                height: 150px;
                border-radius: 10px;
                flex-shrink: 0;
                background: #f8f9fa;
                border: 1px solid #ecf0f1;
                overflow: hidden;
            }
            .incident-image img { width: 100%; height: 100%; object-fit: cover; }
            .incident-image .no-image {
                display: flex;
                align-items: center;
                justify-content: center;
                height: 100%;
                color: #bdc3c7;
                font-size: 14px;
            }
            .incident-details { flex: 1; }
            .incident-details h3 { color: #2d2d2d; font-size: 18px; margin-bottom: 5px; }
            .incident-details .category { color: #7f8c8d; font-size: 14px; margin-bottom: 8px; }
            .incident-details .description { color: #555; font-size: 14px; margin-bottom: 10px; }
            .incident-details .meta {
                display: flex;
                gap: 15px;
                flex-wrap: wrap;
                font-size: 13px;
                color: #7f8c8d;
            }
            .incident-details .meta span { display: flex; align-items: center; gap: 4px; }
            .status-badge {
                padding: 4px 12px;
                border-radius: 20px;
                font-size: 12px;
                font-weight: 600;
            }
            .status-reported { background: #fdf2f2; color: #c0392b; }
            .status-assigned { background: #fef9e7; color: #f39c12; }
            .status-in_progress { background: #ebf5fb; color: #2980b9; }
            .status-resolved { background: #eafaf1; color: #27ae60; }
            .status-rejected { background: #f2f3f4; color: #7f8c8d; }
            .location-link {
                color: #3498db;
                text-decoration: none;
                cursor: pointer;
            }
            .location-link:hover { text-decoration: underline; }
            .empty-state {
                text-align: center;
                padding: 60px;
                background: white;
                border-radius: 15px;
                border: 1px solid #f0f0f0;
            }
            .empty-state h3 { color: #2d2d2d; font-size: 20px; margin-bottom: 10px; }
            .empty-state p { color: #7f8c8d; }
            .btn {
                display: inline-block;
                padding: 12px 30px;
                background: #e67e22;
                color: white;
                border: none;
                border-radius: 30px;
                font-size: 14px;
                font-weight: 600;
                cursor: pointer;
                text-decoration: none;
                margin-top: 15px;
                transition: all 0.3s ease;
            }
            .btn:hover { background: #d35400; transform: translateY(-2px); }
            .status-actions {
                margin-top: 10px;
                display: flex;
                gap: 10px;
                flex-wrap: wrap;
            }
            .status-actions .btn-sm {
                padding: 6px 16px;
                border: none;
                border-radius: 20px;
                font-size: 12px;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.3s ease;
            }
            .btn-start { background: #3498db; color: white; }
            .btn-start:hover { background: #2980b9; }
            .btn-resolve { background: #27ae60; color: white; }
            .btn-resolve:hover { background: #229954; }
            .btn-reject { background: #e74c3c; color: white; }
            .btn-reject:hover { background: #c0392b; }
            @media (max-width: 768px) {
                .header { padding: 15px 20px; flex-direction: column; gap: 10px; }
                .incident-card { flex-direction: column; }
                .incident-image { width: 100%; height: 200px; }
            }
        </style>
    </head>
    <body>
        <div class="header">
            <h1>📋 Assigned <span>Incidents</span></h1>
            <div class="header-user">
                <span>👋 Welcome, <%= fullName%></span>
                <a href="logout">Logout</a>
            </div>
        </div>

        <div class="container">
            <%
                String success = request.getParameter("success");
                if (success != null) {
            %>
            <div class="success-message">✅ Incident updated successfully!</div>
            <%
                }
            %>

            <h2 style="margin-bottom:20px; color:#2d2d2d;">Assigned to Me (<%= incidents.size()%>)</h2>

            <% if (incidents.isEmpty()) { %>
            <div class="empty-state">
                <h3>📭 No Incidents Assigned</h3>
                <p>You don't have any incidents assigned to you.</p>
                <a href="worker_dashboard.jsp" class="btn">← Back to Dashboard</a>
            </div>
            <% } else { %>
            <% for (Incident incident : incidents) { %>
            <div class="incident-card">
                <div class="incident-image">
                    <% if (incident.getImagePath() != null && !incident.getImagePath().isEmpty()) {%>
                    <img src="<%= incident.getImagePath()%>" alt="Incident image">
                    <% } else { %>
                    <div class="no-image">📷 No Image</div>
                    <% }%>
                </div>

                <div class="incident-details">
                    <h3><%= incident.getTitle()%> <span class="badge-id">#<%= incident.getId()%></span></h3>
                    <div class="category">📂 <%= incident.getCategory().replace("_", " ")%></div>
                    <p class="description"><%= incident.getDescription()%></p>

                    <div class="meta">
                        <span class="status-badge status-<%= incident.getStatus()%>">
                            <%= incident.getStatus().replace("_", " ")%>
                        </span>
                        <span>⚡ <%= incident.getPriority()%></span>
                        <span>📅 <%= incident.getReportedAt()%></span>
                        <% if (incident.getLatitude() != null && incident.getLongitude() != null) {%>
                        <span>
                            📍 
                            <a href="https://www.google.com/maps?q=<%= incident.getLatitude()%>,<%= incident.getLongitude()%>" 
                               target="_blank" class="location-link">
                                View on Map
                            </a>
                        </span>
                        <% } %>
                        <% if (incident.getAddress() != null && !incident.getAddress().isEmpty()) {%>
                        <span>🏠 <%= incident.getAddress()%></span>
                        <% }%>
                    </div>

                    <!-- Status Update Actions -->
                    <div class="status-actions">
                        <form action="incident/update" method="POST" style="display:inline;">
                            <input type="hidden" name="incidentId" value="<%= incident.getId()%>">
                            <input type="hidden" name="status" value="in_progress">
                            <button type="submit" class="btn-sm btn-start">▶ Start Work</button>
                        </form>
                        <form action="incident/update" method="POST" style="display:inline;">
                            <input type="hidden" name="incidentId" value="<%= incident.getId()%>">
                            <input type="hidden" name="status" value="resolved">
                            <button type="submit" class="btn-sm btn-resolve">✅ Resolve</button>
                        </form>
                        <form action="incident/update" method="POST" style="display:inline;">
                            <input type="hidden" name="incidentId" value="<%= incident.getId()%>">
                            <input type="hidden" name="status" value="rejected">
                            <button type="submit" class="btn-sm btn-reject">✕ Reject</button>
                        </form>
                    </div>
                </div>
            </div>
            <% } %>
            <% }%>

            <div style="text-align:center; margin-top:20px;">
                <a href="worker_dashboard.jsp" class="btn" style="background:#7f8c8d;">← Back to Dashboard</a>
            </div>
        </div>
    </body>
</html>