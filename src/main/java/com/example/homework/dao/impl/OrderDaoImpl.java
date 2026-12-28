package com.example.homework.dao.impl;

import com.example.homework.dao.OrderDao;
import com.example.homework.pojo.Order;

import java.util.List;

public class OrderDaoImpl extends BaseDao implements OrderDao {
    @Override
    public List<Order> orders() {
        String sql = "select * from t_order";
        return queryForList(Order.class,sql);
    }

    @Override
    public int saveOrder(Order order) {

        //System.out.println(" OrderDaoImpl 程序在[" +Thread.currentThread().getName() + "]中");

        String sql = "insert into t_order(`orderId`,`createTime`,`price`,`status`,`userId`) values(?,?,?,?,?)";

        return update(sql,order.getOrderId(),order.getCreateTime(),order.getPrice(),order.getStatus(),order.getUserId());
    }
}
