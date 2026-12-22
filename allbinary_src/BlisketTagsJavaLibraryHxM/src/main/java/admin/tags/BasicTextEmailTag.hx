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
import jre.util.HashMap;
//import javax.servlet.jsp.JspTagException;
import admin.taghelpers.BasicTextEmailHelperFactory;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.http.request.AbResponseHandler;
import org.allbinary.logic.communication.log.LogUtil;
import tags.CustomTagSupport;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class BasicTextEmailTag extends CustomTagSupport {
    public final logUtil : LogUtil;
    private var subject : String = null;
    private var body : String = null;
    public function new() {
        super();
        this.logUtil = LogUtil.getInstance();
    }

    public function setSubject(value : String) : Void {
        this.subject = value;
    }

    public function setBody(value : String) : Void {
        this.body = value;
    }

    public function send() : String {
        try {
            var propertiesHashMap : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
            propertiesHashMap.put("Subject", this.subject);
            propertiesHashMap.put("Body", this.body);
            var anyType : Any = new BasicTextEmailHelperFactory().getInstanceFor(propertiesHashMap, this.pageContext);
            var method : Method = jre.lang.JavaClass.getMethod(std.Type.getClass(anyType), "send");
            method.invoke(anyType, null);
            return "Email Sent";
        } catch (e : haxe.Exception) {
            var error : String = "Failed to Send Email.";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "send()", e);
            }
            return error;
        }
    }

    // throws JspTagException
    public function doStartTag() : Int {
        try {
            this.pageContext.getOut().print(this.send());
            return SKIP_BODY;
        } catch (e : haxe.Exception) {
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return SKIP_BODY;
        }
    }

}

