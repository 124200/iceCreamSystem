package com.example.homework.service;


import com.example.homework.pojo.Cart;
import com.example.homework.pojo.Order;

import java.util.List;

public interface OrderService {
    public List<Order> orders();
    public String createOrder(Cart cart, Integer userId);

}
