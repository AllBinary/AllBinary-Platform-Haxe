/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2011 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
package org.allbinary.business.user.commerce.inventory.order;

import org.allbinary.data.generator.OrderIdGenerator;
import org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntity;
import org.allbinary.data.tables.user.commerce.inventory.order.OrderItemsEntity;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class OrderProcessorUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new OrderProcessorUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : OrderProcessorUtil;
    private static function get_instance() : OrderProcessorUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : OrderProcessorUtil
    #else
    private static final instance : OrderProcessorUtil = new OrderProcessorUtil()
    #end
    ;
    public static function getInstance() : OrderProcessorUtil {
        return OrderProcessorUtil.instance;
    }

    private final ORDER_PROCESSED : String = "Order Processed";
    // throws Exception
    public function process(userName : String, order : Order) : String {
        var orderItems : OrderItemsEntity = new OrderItemsEntity();
        var orderHistory : OrderHistoryEntity = new OrderHistoryEntity();
        order.setId(new OrderIdGenerator().getNext());
        orderItems.insert_String_OrderInterface(userName, order);
        orderHistory.insert_String_Order(userName, order);
        return this.ORDER_PROCESSED;
    }

    public function new() {
    }
}

