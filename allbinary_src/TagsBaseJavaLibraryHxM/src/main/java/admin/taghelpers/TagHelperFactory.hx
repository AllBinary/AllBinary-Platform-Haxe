/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
import org.allbinary.string.CommonStrings;

class TagHelperFactory implements TagHelperFactoryInterface {
    public final commonStrings : CommonStrings = CommonStrings.getInstance();
    public function getInstanceFor(...args : Dynamic) : Dynamic {
        if (args.length == 2) {
            return this.getInstanceFor_HashMap_PageContext(args[0], args[1]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: getInstance");
    }

    // throws Exception, LicensingException
    public function getInstanceFor_HashMap_PageContext(hashMap : HashMap<Dynamic, Dynamic>, pageContext : PageContext) : Any {
        throw new jre.lang.JavaException();
    }

    public function new() {
    }
}

