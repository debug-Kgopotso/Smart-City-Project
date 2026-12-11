package ejb.service;

import ejb.bl.UserFacadeLocal;
import ejb.model.User;
import java.util.Date;
import java.util.List;
import javax.ejb.EJB;
import javax.ejb.Stateless;

@Stateless
public class UserService {

    @EJB
    private UserFacadeLocal userFacade;

    public User createUser(User user) {
        user.setCreatedAt(new Date());
        userFacade.create(user);
        return user;
    }

    public User findUserByUsername(String username) {
        List<User> users = userFacade.findAll();
        for (User user : users) {
            if (user.getUsername().equals(username)) {
                return user;
            }
        }
        return null;
    }

    public User findUserById(Long id) {
        return userFacade.find(id);
    }

    public List<User> findAllUsers() {
        return userFacade.findAll();
    }

    public List<User> findUsersByRole(String role) {
        List<User> allUsers = userFacade.findAll();
        List<User> filteredUsers = new java.util.ArrayList<>();
        for (User user : allUsers) {
            if (role.equals(user.getRole())) {
                filteredUsers.add(user);
            }
        }
        return filteredUsers;
    }

    public User updateUser(User user) {
        userFacade.edit(user);
        return user;
    }

    public void updateLastLogin(Long userId) {
        User user = findUserById(userId);
        if (user != null) {
            user.setLastLogin(new Date());
            userFacade.edit(user);
        }
    }

    public boolean authenticate(String username, String password) {
        User user = findUserByUsername(username);
        return user != null && user.getPassword().equals(password) && user.isActive();
    }
}
