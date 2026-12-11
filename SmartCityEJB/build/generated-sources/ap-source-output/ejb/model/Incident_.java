package ejb.model;

import ejb.model.User;
import java.util.Date;
import javax.annotation.Generated;
import javax.persistence.metamodel.SingularAttribute;
import javax.persistence.metamodel.StaticMetamodel;

@Generated(value="EclipseLink-2.5.2.v20140319-rNA", date="2026-07-15T23:05:34")
@StaticMetamodel(Incident.class)
public class Incident_ { 

    public static volatile SingularAttribute<Incident, Date> reportedAt;
    public static volatile SingularAttribute<Incident, Date> completedAt;
    public static volatile SingularAttribute<Incident, String> address;
    public static volatile SingularAttribute<Incident, byte[]> imageData;
    public static volatile SingularAttribute<Incident, String> imagePath;
    public static volatile SingularAttribute<Incident, Date> assignedAt;
    public static volatile SingularAttribute<Incident, Double> latitude;
    public static volatile SingularAttribute<Incident, String> description;
    public static volatile SingularAttribute<Incident, Date> startedAt;
    public static volatile SingularAttribute<Incident, String> title;
    public static volatile SingularAttribute<Incident, String> priority;
    public static volatile SingularAttribute<Incident, User> assignedTo;
    public static volatile SingularAttribute<Incident, Long> id;
    public static volatile SingularAttribute<Incident, String> category;
    public static volatile SingularAttribute<Incident, User> user;
    public static volatile SingularAttribute<Incident, Double> longitude;
    public static volatile SingularAttribute<Incident, String> status;
    public static volatile SingularAttribute<Incident, String> resolutionNotes;

}