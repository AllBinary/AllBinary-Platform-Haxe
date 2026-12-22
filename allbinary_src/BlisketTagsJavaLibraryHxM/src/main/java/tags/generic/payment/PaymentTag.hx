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
package tags.generic.payment;

//import javax.servlet.jsp.JspTagException;
import org.allbinary.business.user.commerce.money.payment.PaymentData;
import org.allbinary.logic.communication.http.request.AbResponseHandler;
import org.allbinary.logic.system.security.licensing.LicensingException;
import tags.StoreValidationTransformTag;

class PaymentTag extends StoreValidationTransformTag {
    public function new() {
        super();
    }

    // throws JspTagException
    public override function doStartTag() : Int {
        try {
            this.setName("Basic Payment View");
            this.setObjectFile("views.generic.payment.ValidationView");
            if (this.getCommand() != null) {
                if (jre.lang.JavaObject.compareTo(this.getCommand(), PaymentData.VIEW) == 0 || jre.lang.JavaObject.compareTo(this.getCommand(), PaymentData.CHANGE) == 0 || jre.lang.JavaObject.compareTo(this.getCommand(), PaymentData.ADDNEW) == 0) {
                } else if (jre.lang.JavaObject.compareTo(this.getCommand(), this.commonStrings.INSERT) == 0) {
                } else if (jre.lang.JavaObject.compareTo(this.getCommand(), this.commonStrings.DELETE) == 0) {
                    return this.EVAL_BODY_INCLUDE;
                } else if (jre.lang.JavaObject.compareTo(this.getCommand(), PaymentData.SELECT) == 0) {
                    return this.EVAL_BODY_INCLUDE;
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

