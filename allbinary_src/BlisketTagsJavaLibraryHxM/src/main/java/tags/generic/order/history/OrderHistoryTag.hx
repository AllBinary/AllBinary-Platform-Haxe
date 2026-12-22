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
package tags.generic.order.history;

import jre.lang.reflect.Method;
//import javax.servlet.jsp.JspTagException;
import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData;
import org.allbinary.logic.communication.http.request.AbResponseHandler;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.system.security.licensing.LicensingException;
import taghelpers.OrderHistoryHelperFactory;
import tags.StoreValidationTransformTag;
import org.allbinary.globals.GLOBALS2;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class OrderHistoryTag extends StoreValidationTransformTag {
    public final logUtil_OrderHistoryTag : LogUtil;
    private var status : String = null;
    public function new() {
        super();
        this.logUtil_OrderHistoryTag = LogUtil.getInstance();
    }

    public function setStatus(value : String) : Void {
        this.status = value;
    }

    // throws LicensingException
    private function setOrderStatus() : String {
        try {
            var anyType : Any = new OrderHistoryHelperFactory().getInstanceFor(this.getPropertiesHashMap(), pageContext);
            var helperClass : Class<Dynamic> = std.Type.getClass(anyType);
            var method : Method = jre.lang.JavaClass.getMethod(helperClass, "setOrderStatus");
            var result : String = (cast method.invoke(anyType, null) : String);
            return result;
        } catch (e : LicensingException) {
            throw e;
        } catch (e : haxe.Exception) {
            var error : String = "Failed to view order table";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil_OrderHistoryTag.put(this.commonStrings.EXCEPTION, this, "setOrderStatus()", e);
            }
            return error;
        }
    }

    // throws JspTagException
    public override function doStartTag() : Int {
        try {
            this.setName("Basic Order History View");
            this.setObjectFile("views.generic.order.history.ValidationView");
            if (this.getCommand() != null) {
                if (jre.lang.JavaObject.compareTo(this.getCommand(), OrderHistoryData.SETSTATUS) == 0) {
                    this.getPropertiesHashMap().put(OrderHistoryData.STATUS, this.status);
                    pageContext.getOut().print(this.setOrderStatus());
                } else if (jre.lang.JavaObject.compareTo(this.getCommand(), GLOBALS2.VIEW) == 0) {
                } else {
                    throw new jre.lang.JavaException("No Such View Command: " + this.getCommand());
                }
                return super.doStartTag();
            }
            throw new jre.lang.JavaException("Command Null");
        } catch (e : LicensingException) {
            AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e);
            return SKIP_BODY;
        } catch (e : haxe.Exception) {
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return SKIP_BODY;
        }
    }

}

