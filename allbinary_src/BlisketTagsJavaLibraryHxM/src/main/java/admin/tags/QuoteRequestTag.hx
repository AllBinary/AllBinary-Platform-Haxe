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
import admin.taghelpers.QuoteHelperFactory;
import admin.taghelpers.QuoteRequestHelperFactory;
import org.allbinary.business.context.modules.storefront.StoreFrontData;
import org.allbinary.logic.communication.http.request.AbResponseHandler;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.system.security.licensing.LicensingException;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class QuoteRequestTag extends TableTag {
    public final logUtil_QuoteRequestTag : LogUtil;
    private var storeName : String = null;
    public function new() {
        super();
        this.logUtil_QuoteRequestTag = LogUtil.getInstance();
        this.setTagHelperFactory(new QuoteHelperFactory());
        this.setTagRequestHelperFactory(new QuoteRequestHelperFactory());
    }

    public function setStoreName(storeName : String) : Void {
        this.storeName = storeName;
    }

    // throws LicensingException
    private function email() : String {
        try {
            var anyType : Any = new QuoteHelperFactory().getInstanceFor(this.getPropertiesHashMap(), pageContext);
            var helperClass : Class<Dynamic> = std.Type.getClass(anyType);
            var method : Method = jre.lang.JavaClass.getMethod(helperClass, "email");
            var result : String = (cast method.invoke(anyType, null) : String);
            return result;
        } catch (e : LicensingException) {
            throw e;
        } catch (e : haxe.Exception) {
            var error : String = "Failed to send QuoteRequest emails";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil_QuoteRequestTag.put(this.commonStrings.EXCEPTION, this, "sendEmail()", e);
            }
            return error;
        }
    }

    // throws JspTagException
    public override function doStartTag() : Int {
        try {
            if (this.getCommand() != null) {
                this.getPropertiesHashMap().put(StoreFrontData.getInstance().NAME, this.storeName);
                if (jre.lang.JavaObject.compareTo(this.getCommand(), "EMAIL") == 0) {
                    this.email();
                    return this.EVAL_BODY_INCLUDE;
                } else {
                    return super.doStartTag();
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

