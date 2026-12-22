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
package admin.taghelpers;

import jre.util.HashMap;
//import javax.servlet.http.HttpServletRequest;
//import javax.servlet.jsp.PageContext;
import org.allbinary.business.user.commerce.inventory.order.OrderData;
import org.allbinary.business.user.commerce.inventory.order.OrderHistory;
import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData;
import org.allbinary.business.user.commerce.inventory.order.status.OrderStatusEmail;
import org.allbinary.business.user.commerce.shipping.ShippingMethodData;
import org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityFactory;
import org.allbinary.data.tables.user.commerce.inventory.order.OrderItemsEntityFactory;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory;
import org.allbinary.string.CommonPhoneStrings;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class OrderHistoryRequestHelper extends TagHelper {
    public final logUtil : LogUtil;
    private final abeClientInformation : AbeClientInformationInterface;
    private var request : HttpServletRequest;
    private var id : String = null;
    private var groupId : String = null;
    private var status : String = null;
    public function new(hashMap : HashMap<Dynamic, Dynamic>, pageContext : PageContext) {
        super();
        this.logUtil = LogUtil.getInstance();
        this.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance();
        this.request = (cast pageContext.getRequest() : HttpServletRequest);
        this.getFormData();
    }

    private function getFormData() : Void {
        this.id = this.request.getParameter(OrderData.ID);
        this.groupId = this.request.getParameter(ShippingMethodData.GROUP);
        this.status = this.request.getParameter(OrderHistoryData.STATUS);
    }

    public function setOrderStatus(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.setOrderStatus_();
        }
        if (args.length == 1) {
            return this.setOrderStatus_String(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: setOrderStatus");
    }

    public function setOrderStatus_() : String {
        try {
            if (Reflect.compare(this.groupId, CommonPhoneStrings.getInstance().ZERO) != 0) {
                if (OrderItemsEntityFactory.getInstance().isEverythingShipped(this.id)) {
                    this.status = OrderHistoryData.SHIPPED;
                } else {
                    this.status = OrderHistoryData.PARTIALLYSHIPPED;
                }
            }
            var success : String = "Status successfully set to: " + this.status;
            OrderHistoryEntityFactory.getInstance().setStatus(this.id, this.status);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS)) {
                this.logUtil.putF("Success", this, "setOrderStatus()");
            }
            return success;
        } catch (e : haxe.Exception) {
            var error : String = "Failed to set order status";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "setOrderStatus()", e);
            }
            return error;
        }
    }

    public function setOrderStatus_String(newStatus : String) : String {
        try {
            if (newStatus == null) {
                newStatus = this.status;
            }
            var success : String = "Status successfully set to: " + newStatus;
            OrderHistoryEntityFactory.getInstance().setStatus(this.id, newStatus);
            final orderHistory : OrderHistory = OrderHistoryEntityFactory.getInstance().getOrder(this.id);
            new OrderStatusEmail(this.abeClientInformation, orderHistory).process();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS)) {
                this.logUtil.putF("Success", this, "setOrderStatus()");
            }
            return success;
        } catch (e : haxe.Exception) {
            var error : String = "Failed to view order table";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "setOrderStatus(newStatus)", e);
            }
            return error;
        }
    }

}

