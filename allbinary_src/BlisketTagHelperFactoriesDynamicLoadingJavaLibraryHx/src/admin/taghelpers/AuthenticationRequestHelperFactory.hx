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
//import javax.servlet.jsp.PageContext;
import org.allbinary.logic.system.security.licensing.LicensingException;
//import javax.servlet.http.HttpServletRequest;

class AuthenticationRequestHelperFactory implements TagHelperFactoryInterface {
    private static final CLASSNAME : String = "admin.taghelpers.AuthenticationRequestHelper";
    private static final FACTORYNAME : String = "AuthenticationRequestHelperFactory";
    public function new() {
    }

    public function getInstanceFor(...args : Dynamic) : Dynamic {
        if (args.length == 2 && (args[0] == null || Std.isOfType(args[0], HashMap)) && (args[1] == null || Std.isOfType(args[1], PageContext))) {
            return this.getInstanceFor_HashMap_PageContext(args[0], args[1]);
        }
        if (args.length == 2) {
            return this.getInstanceFor_HashMap_HttpServletRequest(args[0], args[1]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: getInstance");
    }

    // throws LicensingException
    public function getInstanceFor_HashMap_PageContext(hashMap : HashMap<Dynamic, Dynamic>, pageContext : PageContext) : Any {
        return HelperFactory.getInstance(AuthenticationRequestHelperFactory.FACTORYNAME, AuthenticationRequestHelperFactory.CLASSNAME, hashMap, pageContext);
    }

    // throws LicensingException
    public function getInstanceFor_HashMap_HttpServletRequest(hashMap : HashMap<Dynamic, Dynamic>, httpServletRequest : HttpServletRequest) : Any {
        return HelperFactory.getInstance(AuthenticationRequestHelperFactory.FACTORYNAME, AuthenticationRequestHelperFactory.CLASSNAME, hashMap, httpServletRequest);
    }

}

