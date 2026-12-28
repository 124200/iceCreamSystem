package com.example.homework.dao;


import com.example.homework.pojo.Order;

import java.util.List;

public interface OrderDao {
    public List<Order> orders();

    public int saveOrder(Order order);

}
