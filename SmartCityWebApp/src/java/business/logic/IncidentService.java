package ejb.service;

import ejb.bl.IncidentFacadeLocal;
import ejb.model.Incident;
import ejb.model.User;
import java.util.Date;
import java.util.List;
import javax.ejb.EJB;
import javax.ejb.Stateless;

@Stateless
public class IncidentService {

    @EJB
    private IncidentFacadeLocal incidentFacade;

    public Incident createIncident(Incident incident) {
        incident.setReportedAt(new Date());
        incidentFacade.create(incident);
        return incident;
    }

    public Incident createIncidentWithImage(Incident incident, byte[] imageData) {
        incident.setReportedAt(new Date());
        incident.setImageData(imageData);
        incidentFacade.create(incident);
        return incident;
    }

    public Incident findIncidentById(Long id) {
        return incidentFacade.find(id);
    }

    public List<Incident> findAllIncidents() {
        List<Incident> incidents = incidentFacade.findAll();
        incidents.sort((i1, i2) -> i2.getReportedAt().compareTo(i1.getReportedAt()));
        return incidents;
    }

    public List<Incident> findIncidentsByUser(User user) {
        List<Incident> allIncidents = incidentFacade.findAll();
        List<Incident> userIncidents = new java.util.ArrayList<>();
        for (Incident incident : allIncidents) {
            if (user.getId().equals(incident.getUser().getId())) {
                userIncidents.add(incident);
            }
        }
        userIncidents.sort((i1, i2) -> i2.getReportedAt().compareTo(i1.getReportedAt()));
        return userIncidents;
    }

    public List<Incident> findIncidentsByStatus(String status) {
        List<Incident> allIncidents = incidentFacade.findAll();
        List<Incident> filtered = new java.util.ArrayList<>();
        for (Incident incident : allIncidents) {
            if (status.equals(incident.getStatus())) {
                filtered.add(incident);
            }
        }
        filtered.sort((i1, i2) -> i2.getReportedAt().compareTo(i1.getReportedAt()));
        return filtered;
    }

    public List<Incident> findIncidentsAssignedTo(User user) {
        List<Incident> allIncidents = incidentFacade.findAll();
        List<Incident> assigned = new java.util.ArrayList<>();
        for (Incident incident : allIncidents) {
            if (incident.getAssignedTo() != null
                    && user.getId().equals(incident.getAssignedTo().getId())) {
                assigned.add(incident);
            }
        }
        assigned.sort((i1, i2) -> {
            int priorityCompare = i2.getPriority().compareTo(i1.getPriority());
            if (priorityCompare != 0) {
                return priorityCompare;
            }
            return i1.getReportedAt().compareTo(i2.getReportedAt());
        });
        return assigned;
    }

    public Incident updateIncidentStatus(Long incidentId, String status, User assignedTo) {
        Incident incident = findIncidentById(incidentId);
        if (incident != null) {
            incident.setStatus(status);

            if ("assigned".equals(status) && assignedTo != null) {
                incident.setAssignedTo(assignedTo);
                incident.setAssignedAt(new Date());
            } else if ("in_progress".equals(status)) {
                incident.setStartedAt(new Date());
            } else if ("resolved".equals(status) || "rejected".equals(status)) {
                incident.setCompletedAt(new Date());
            }

            incidentFacade.edit(incident);
            return incident;
        }
        return null;
    }

    public Incident updateResolutionNotes(Long incidentId, String notes) {
        Incident incident = findIncidentById(incidentId);
        if (incident != null) {
            incident.setResolutionNotes(notes);
            incidentFacade.edit(incident);
            return incident;
        }
        return null;
    }

    public long countIncidentsByStatus(String status) {
        List<Incident> all = incidentFacade.findAll();
        long count = 0;
        for (Incident incident : all) {
            if (status.equals(incident.getStatus())) {
                count++;
            }
        }
        return count;
    }

    public long countIncidentsByCategory(String category) {
        List<Incident> all = incidentFacade.findAll();
        long count = 0;
        for (Incident incident : all) {
            if (category.equals(incident.getCategory())) {
                count++;
            }
        }
        return count;
    }

    public java.util.Map<String, Long> getIncidentsByCategory() {
        List<Incident> all = incidentFacade.findAll();
        java.util.Map<String, Long> categoryMap = new java.util.HashMap<>();
        for (Incident incident : all) {
            String category = incident.getCategory();
            categoryMap.put(category, categoryMap.getOrDefault(category, 0L) + 1);
        }
        return categoryMap;
    }
}
