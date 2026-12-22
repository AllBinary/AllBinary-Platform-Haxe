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
package tags.generic.address.shipping;

//import javax.servlet.jsp.JspTagException;
import org.allbinary.logic.communication.http.request.AbResponseHandler;
import org.allbinary.logic.system.security.licensing.LicensingException;
import tags.StoreValidationTransformTag;
import org.allbinary.globals.GLOBALS2;

class TaxAddressTag extends StoreValidationTransformTag {
    public function new() {
        super();
    }

    // throws JspTagException
    public override function doStartTag() : Int {
        try {
            if (this.getCommand() != null) {
                if (jre.lang.JavaObject.compareTo(this.getCommand(), GLOBALS2.VIEW) == 0) {
                    this.setName("Basic Shipping Address View");
                    this.setObjectFile("views.generic.address.shipping.TaxValidationView");
                } else if (jre.lang.JavaObject.compareTo(this.getCommand(), GLOBALS2.NEW) == 0) {
                    this.setName("Basic Shipping Address View");
                    this.setObjectFile("views.generic.address.shipping.NewValidationView");
                } else if (jre.lang.JavaObject.compareTo(this.getCommand(), this.commonStrings.INSERT) == 0) {
                    this.setName("Basic Shipping Address View");
                    this.setObjectFile("views.generic.address.shipping.AddTaxValidationView");
                } else if (jre.lang.JavaObject.compareTo(this.getCommand(), this.commonStrings.UPDATE) == 0) {
                    this.setName("Basic Shipping Address View");
                    this.setObjectFile("views.generic.address.shipping.UpdateTaxValidationView");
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

