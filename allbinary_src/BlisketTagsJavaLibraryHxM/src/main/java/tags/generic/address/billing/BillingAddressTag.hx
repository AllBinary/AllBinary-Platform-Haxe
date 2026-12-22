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
package tags.generic.address.billing;

//import javax.servlet.jsp.JspTagException;
import org.allbinary.business.user.address.BillingAddressData;
import org.allbinary.logic.communication.http.request.AbResponseHandler;
import org.allbinary.logic.system.security.licensing.LicensingException;
import tags.StoreValidationTransformTag;
import org.allbinary.globals.GLOBALS2;

class BillingAddressTag extends StoreValidationTransformTag {
    public function new() {
        super();
    }

    // throws JspTagException
    public override function doStartTag() : Int {
        try {
            if (this.getCommand() != null) {
                if (jre.lang.JavaObject.compareTo(this.getCommand(), GLOBALS2.VIEW) == 0) {
                    this.setName("Basic Billing Address View");
                    this.setObjectFile("views.generic.address.billing.ValidationView");
                } else if (jre.lang.JavaObject.compareTo(this.getCommand(), GLOBALS2.EDIT) == 0) {
                    this.setName("Basic Billing Address View");
                    this.setObjectFile("views.generic.address.billing.EditValidationView");
                } else if (jre.lang.JavaObject.compareTo(this.getCommand(), GLOBALS2.NEW) == 0) {
                    this.setName("Basic Billing Address View");
                    this.setObjectFile("views.generic.address.billing.NewValidationView");
                } else if (jre.lang.JavaObject.compareTo(this.getCommand(), this.commonStrings.INSERT) == 0) {
                    this.setName("Basic Billing Address View");
                    this.setObjectFile("views.generic.address.billing.AddValidationView");
                } else if (jre.lang.JavaObject.compareTo(this.getCommand(), this.commonStrings.DELETE) == 0) {
                    this.setName("Basic Billing Address View");
                    this.setObjectFile("views.generic.address.billing.DeleteValidationView");
                } else if (jre.lang.JavaObject.compareTo(this.getCommand(), BillingAddressData.SELECT) == 0) {
                    this.setName("Basic Billing Address View");
                    this.setObjectFile("views.generic.address.billing.SelectValidationView");
                } else if (jre.lang.JavaObject.compareTo(this.getCommand(), BillingAddressData.SETTOSHIPPINGADDRESS) == 0) {
                    this.setName("Basic Billing Address View");
                    this.setObjectFile("views.generic.address.billing.SetValidationView");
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

