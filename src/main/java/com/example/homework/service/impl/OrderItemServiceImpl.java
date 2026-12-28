package com.example.homework.service.impl;

import com.example.homework.dao.OrderItemDao;
import com.example.homework.dao.impl.OrderItemDaoImpl;
import com.example.homework.pojo.OrderItem;
import com.example.homework.service.OrderItemService;

import java.util.List;

public class OrderItemServiceImpl implements OrderItemService {
    private OrderItemDao orderItemDao = new OrderItemDaoImpl();
    @Override
    public List<OrderItem> queryOrderItemByOrderId(String orderId) {
        return orderItemDao.queryOrderItemByOrderId(orderId);
    }
}
