package ejb.bl;

import ejb.model.Incident;
import javax.ejb.Stateless;
import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;

@Stateless
public class IncidentFacade extends AbstractFacade<Incident> implements IncidentFacadeLocal {

    @PersistenceContext(unitName = "SmartCityEJBPU")
    private EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }

    public IncidentFacade() {
        super(Incident.class);
    }
}
