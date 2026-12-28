package com.example.homework.service;

import com.example.homework.pojo.OrderItem;

import java.util.List;

public interface OrderItemService {
    public List<OrderItem> queryOrderItemByOrderId(String orderId);
}
