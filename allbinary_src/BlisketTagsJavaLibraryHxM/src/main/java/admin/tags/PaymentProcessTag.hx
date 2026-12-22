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
import admin.taghelpers.PaymentProcessHelperFactory;
import org.allbinary.logic.communication.http.request.AbResponseHandler;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.system.security.licensing.LicensingException;
import tags.StoreValidationTransformTag;
import org.allbinary.globals.GLOBALS2;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class PaymentProcessTag extends StoreValidationTransformTag {
    public final logUtil_PaymentProcessTag : LogUtil;
    public function new() {
        super();
        this.logUtil_PaymentProcessTag = LogUtil.getInstance();
    }

    // throws LicensingException, Exception
    public function process() : String {
        try {
            var anyType : Any = new PaymentProcessHelperFactory().getInstanceFor(this.getPropertiesHashMap(), this.pageContext);
            var helperClass : Class<Dynamic> = std.Type.getClass(anyType);
            var method : Method = jre.lang.JavaClass.getMethod(helperClass, commonStrings.PROCESS);
            var result : String = (cast method.invoke(anyType, null) : String);
            return result;
        } catch (e : LicensingException) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LICENSINGERROR)) {
                this.logUtil_PaymentProcessTag.put("LicensingException", this, this.commonStrings.PROCESS, e);
            }
            throw e;
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR)) {
                this.logUtil_PaymentProcessTag.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
            }
            throw e;
        }
    }

    // throws JspTagException
    public override function doStartTag() : Int {
        try {
            if (jre.lang.JavaObject.compareTo(this.getCommand(), GLOBALS2.AUTHORIZEORDEREVALBODYONERROR) == 0 || jre.lang.JavaObject.compareTo(this.getCommand(), GLOBALS2.AUTHORIZEORDERANDEVALBODY) == 0 || jre.lang.JavaObject.compareTo(this.getCommand(), GLOBALS2.AUTHORIZEFORMEVALBODYONERROR) == 0) {
                this.pageContext.getOut().print(this.process() + "<br />");
                if (jre.lang.JavaObject.compareTo(this.getCommand(), GLOBALS2.AUTHORIZEORDEREVALBODYONERROR) == 0) {
                    return this.SKIP_BODY;
                } else {
                    return this.EVAL_BODY_INCLUDE;
                }
            } else {
                throw new jre.lang.JavaException("No Such Payment Processing Command");
            }
        } catch (e : haxe.Exception) {
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return SKIP_BODY;
        }
    }

}

