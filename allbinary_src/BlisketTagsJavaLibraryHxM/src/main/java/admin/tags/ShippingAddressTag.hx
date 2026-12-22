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
package admin.tags;

import jre.lang.reflect.Method;
//import javax.servlet.jsp.JspTagException;
import admin.taghelpers.ShippingAddressHelperFactory;
import org.allbinary.business.user.address.ShippingAddressData;
import org.allbinary.logic.communication.http.request.AbResponseHandler;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.system.security.licensing.LicensingException;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class ShippingAddressTag extends TableTag {
    public final logUtil_ShippingAddressTag : LogUtil;
    private var value : String = null;
    public function new() {
        super();
        this.logUtil_ShippingAddressTag = LogUtil.getInstance();
        this.setTagHelperFactory(new ShippingAddressHelperFactory());
        this.setTagRequestHelperFactory(new ShippingAddressHelperFactory());
    }

    public function setValue(value : String) : Void {
        this.value = value;
    }

    // throws LicensingException
    private function set() : String {
        try {
            var anyType : Any = new ShippingAddressHelperFactory().getInstanceFor(this.getPropertiesHashMap(), this.pageContext);
            var addressHelperClass : Class<Dynamic> = std.Type.getClass(anyType);
            var method : Method = jre.lang.JavaClass.getMethod(addressHelperClass, "set");
            var result : String = (cast method.invoke(anyType, null) : String);
            return result;
        } catch (e : LicensingException) {
            throw e;
        } catch (e : haxe.Exception) {
            var error : String = "Failed to set Shipping Address";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil_ShippingAddressTag.put(this.commonStrings.EXCEPTION, this, "set()", e);
            }
            return error;
        }
    }

    // throws LicensingException
    private function setToBillingAddress() : String {
        try {
            var anyType : Any = new ShippingAddressHelperFactory().getInstanceFor(this.getPropertiesHashMap(), this.pageContext);
            var addressHelperClass : Class<Dynamic> = std.Type.getClass(anyType);
            var method : Method = jre.lang.JavaClass.getMethod(addressHelperClass, "setToBillingAddress");
            var result : String = (cast method.invoke(anyType, null) : String);
            return result;
        } catch (e : LicensingException) {
            throw e;
        } catch (e : haxe.Exception) {
            var error : String = "Failed Setting Shipping address to Billing Address";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil_ShippingAddressTag.put(this.commonStrings.EXCEPTION, this, "setShippingAddressToBillingAddress()", e);
            }
            return error;
        }
    }

    // throws JspTagException
    public override function doStartTag() : Int {
        try {
            if (this.isEnabled()) {
                if (this.getCommand() != null) {
                    if (jre.lang.JavaObject.compareTo(this.getCommand(), ShippingAddressData.SELECT) == 0) {
                        this.set();
                        return this.EVAL_BODY_INCLUDE;
                    } else if (jre.lang.JavaObject.compareTo(this.getCommand(), ShippingAddressData.SETTOBILLINGADDRESS) == 0) {
                        this.setToBillingAddress();
                    } else {
                        return super.doStartTag();
                    }
                }
            }
            return SKIP_BODY;
        } catch (e : LicensingException) {
            AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e);
            return SKIP_BODY;
        } catch (e : haxe.Exception) {
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return SKIP_BODY;
        }
    }

}

