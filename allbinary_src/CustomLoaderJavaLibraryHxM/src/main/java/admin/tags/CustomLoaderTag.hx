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
import admin.taghelpers.CustomLoaderHelperFactory;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.http.request.AbResponseHandler;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.system.security.licensing.LicensingException;
import tags.CustomTagSupport;
import org.allbinary.globals.GLOBALS2;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class CustomLoaderTag extends CustomTagSupport {
    public final logUtil : LogUtil;
    private var command : String = null;
    private var webappPath : String = null;
    private var propertiesHashMap : HashMap<Dynamic, Dynamic> = null;
    public function new() {
        super();
        this.logUtil = LogUtil.getInstance();
    }

    public function setCommand(command : String) : Void {
        this.command = command;
    }

    public function setWebappPath(value : String) : Void {
        this.webappPath = value;
    }

    // throws LicensingException
    private function setCustomLoaderWebappPath() : Void {
        try {
            var anyType : Any = new CustomLoaderHelperFactory().getInstanceFor(this.propertiesHashMap, pageContext);
            var helperClass : Class<Dynamic> = std.Type.getClass(anyType);
            var methodParams : haxe.ds.Vector<Class<Dynamic>> = haxe.ds.Vector.fromArrayCopy(([std.Type.getClass(this.webappPath)] : Array<Class<Dynamic>>));
            var methodArgs : haxe.ds.Vector<Any> = haxe.ds.Vector.fromArrayCopy(([this.webappPath] : Array<Any>));
            var setMethod : Method = jre.lang.JavaClass.getMethod(helperClass, "setWebappPath");
            setMethod.invoke(anyType, methodArgs);
        } catch (e : LicensingException) {
            throw e;
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "setCustomLoaderWebappPath()", e);
            }
        }
    }

    // throws JspTagException
    public function doStartTag() : Int {
        try {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG)) {
                this.logUtil.putF(this.commonStrings.START, this, tagStrings.DO_START_TAG);
            }
            if (this.command != null) {
                this.propertiesHashMap = StdUtil.getInstance().createHashMap();
                if (Reflect.compare(this.command, GLOBALS2.SET) == 0) {
                    this.setCustomLoaderWebappPath();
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

