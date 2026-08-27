package service;

import model.User;

public class LoginService {

    public boolean checkLogin(User user) {

        return "admin".equals(user.getUsername())
                && "123456".equals(user.getPassword());
    }
}
