/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package ejb.bl;

import ejb.model.Incident;
import java.util.List;
import javax.ejb.Local;

/**
 *
 * @author blukr
 */
@Local
public interface IncidentFacadeLocal {

    void create(Incident incident);

    void edit(Incident incident);

    void remove(Incident incident);

    Incident find(Object id);

    List<Incident> findAll();

    List<Incident> findRange(int[] range);

    int count();
    
}
