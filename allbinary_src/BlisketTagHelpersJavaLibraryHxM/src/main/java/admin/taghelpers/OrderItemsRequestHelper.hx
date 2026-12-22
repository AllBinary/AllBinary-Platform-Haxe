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
import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData;
import org.allbinary.business.user.commerce.shipping.ShippingMethodData;
import org.allbinary.data.tables.user.commerce.inventory.order.OrderItemsEntityFactory;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class OrderItemsRequestHelper extends TagHelper {
    public final logUtil : LogUtil;
    private var request : HttpServletRequest;
    private var id : String = null;
    private var groupId : String = null;
    private var status : String = null;
    public function new(hashMap : HashMap<Dynamic, Dynamic>, pageContext : PageContext) {
        super();
        this.logUtil = LogUtil.getInstance();
        this.request = (cast pageContext.getRequest() : HttpServletRequest);
        this.getFormData();
    }

    private function getFormData() : Void {
        this.id = this.request.getParameter(OrderData.ID);
        this.groupId = this.request.getParameter(ShippingMethodData.GROUP);
        this.status = this.request.getParameter(OrderHistoryData.STATUS);
    }

    public function setOrderStatus(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            return this.setOrderStatus_String(args[0]);
        }
        if (args.length == 0) {
            return this.setOrderStatus_();
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: setOrderStatus");
    }

    public function setOrderStatus_String(newStatus : String) : String {
        try {
            if (newStatus == null) {
                newStatus = this.status;
            }
            var success : String = "Status successfully set to: " + newStatus;
            OrderItemsEntityFactory.getInstance().setStatus(this.id, this.groupId, newStatus);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS)) {
                this.logUtil.putF(success, this, "setOrderStatus(newStatus)");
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

    public function setOrderStatus_() : String {
        try {
            var success : String = "Status successfully set to: " + this.status;
            OrderItemsEntityFactory.getInstance().setStatus(this.id, this.groupId, this.status);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS)) {
                this.logUtil.putF(success, this, "setOrderStatus(newStatus)");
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

