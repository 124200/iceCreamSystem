package com.example.homework.dao.impl;

import com.example.homework.dao.UserDao;
import com.example.homework.pojo.User;

import java.util.List;

public class UserDaoImpl extends BaseDao implements UserDao {
    @Override
    public User queryUserByUsername(String username) {
        String sql = "select `id`,`username`,`password`,`email` from t_user where username = ?";
        return queryForOne(User.class, sql, username);
    }

    @Override
    public User queryUserByUsernameAndPassword(String username, String password) {
        String sql = "select `id`,`username`,`password`,`email` from t_user where username = ? and password = ?";
        return queryForOne(User.class, sql, username,password);
    }

    @Override
    public int saveUser(User user) {
        String sql = "insert into t_user(`username`,`password`,`email`) values(?,?,?)";
        return update(sql, user.getUsername(),user.getPassword(),user.getEmail());
    }

    @Override
    public List<User> selectAllUser() {
        String sql = "select * from t_user";
        return queryForList(User.class,sql);
    }

    @Override
    public int updateUser(User user) {
        String sql = "update t_user set id=?, username=? ,password=? ,email=? where id=?";
       return update(sql, user.getId(), user.getUsername(), user.getPassword(), user.getEmail(), user.getId());
    }

    @Override
    public int deleteUser(int id) {
        String sql = "delete from t_user where id= ?";
        return update(sql,id);
    }

    @Override
    public User getUserById(int id) {
        String sql = "select * from t_user where id = ?";
        return queryForOne(User.class,sql,id);
    }
}
