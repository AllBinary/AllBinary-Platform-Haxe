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
package tags;

import jre.lang.reflect.Method;
//import javax.servlet.jsp.JspTagException;
import org.allbinary.logic.communication.http.request.AbResponseHandler;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.system.security.licensing.LicensingException;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class XmlValidationTransformTag extends TransformTag {
    public final logUtil_XmlValidationTransformTag : LogUtil;
    public function new() {
        super();
        this.logUtil_XmlValidationTransformTag = LogUtil.getInstance();
    }

    // throws Exception
    private function isValid() : Bool {
        try {
            var helperClass : Class<Dynamic> = std.Type.getClass(this.getHelper());
            var method : Method = jre.lang.JavaClass.getMethod(helperClass, commonStrings.IS_VALID);
            var result : Null<Bool> = (cast method.invoke(this.getHelper(), null) : Null<Bool>);
            return result;
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil_XmlValidationTransformTag.put(this.commonStrings.EXCEPTION, this, this.commonStrings.IS_VALID, e);
            }
            throw e;
        }
    }

    // throws JspTagException
    public override function doStartTag() : Int {
        try {
            this.setHelper();
            if (this.isValid()) {
                super.doStartTag();
                return this.EVAL_BODY_INCLUDE;
            } else {
                super.doStartTag();
                return this.SKIP_BODY;
            }
        } catch (e : LicensingException) {
            AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e);
            return SKIP_BODY;
        } catch (e : haxe.Exception) {
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return SKIP_BODY;
        }
    }

}

