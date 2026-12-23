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
package admin.taghelpers;

import jre.util.HashMap;
//import javax.servlet.http.HttpServletRequest;
//import javax.servlet.jsp.PageContext;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.system.security.licensing.LicensingException;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class AuthenticationRequestHelperFactory extends TagHelperFactory {
    public final logUtil : LogUtil;
    public function new() {
        super();
        this.logUtil = LogUtil.getInstance();
    }

    public override function getInstanceFor(...args : Dynamic) : Dynamic {
        if (args.length == 2 && (args[0] == null || Std.isOfType(args[0], HashMap)) && (args[1] == null || Std.isOfType(args[1], PageContext))) {
            return this.getInstanceFor_HashMap_PageContext(args[0], args[1]);
        }
        if (args.length == 2 && (args[0] == null || Std.isOfType(args[0], HashMap)) && (args[1] == null || Std.isOfType(args[1], HttpServletRequest))) {
            return this.getInstanceFor_HashMap_HttpServletRequest(args[0], args[1]);
        }
        return super.getInstanceFor(...args);
    }

    // throws LicensingException
    public override function getInstanceFor_HashMap_PageContext(hashMap : HashMap<Dynamic, Dynamic>, pageContext : PageContext) : Any {
        try {
            return new AuthenticationRequestHelper(hashMap, pageContext);
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_INSTANCE, e);
            }
            return null;
        }
    }

    // throws LicensingException
    public function getInstanceFor_HashMap_HttpServletRequest(hashMap : HashMap<Dynamic, Dynamic>, httpServletRequest : HttpServletRequest) : Any {
        try {
            return new AuthenticationRequestHelper(hashMap, httpServletRequest);
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_INSTANCE, e);
            }
            return null;
        }
    }

}

