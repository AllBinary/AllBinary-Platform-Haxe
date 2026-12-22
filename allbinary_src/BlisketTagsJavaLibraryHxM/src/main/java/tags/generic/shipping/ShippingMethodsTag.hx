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
package tags.generic.shipping;

//import javax.servlet.jsp.JspTagException;
import org.allbinary.logic.communication.http.request.AbResponseHandler;
import org.allbinary.logic.system.security.licensing.LicensingException;
import tags.StoreValidationTransformTag;
import org.allbinary.globals.GLOBALS2;

class ShippingMethodsTag extends StoreValidationTransformTag {
    public function new() {
        super();
    }

    // throws JspTagException
    public override function doStartTag() : Int {
        try {
            if (this.getCommand() != null) {
                this.setName("Basic Shipping View");
                this.setObjectFile("views.generic.shipping.ValidationView");
                if (jre.lang.JavaObject.compareTo(this.getCommand(), GLOBALS2.VIEW) == 0) {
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

