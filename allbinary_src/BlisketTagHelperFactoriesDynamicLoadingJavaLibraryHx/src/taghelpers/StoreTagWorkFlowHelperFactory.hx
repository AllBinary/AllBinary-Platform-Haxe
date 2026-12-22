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
package taghelpers;

import jre.util.HashMap;
//import javax.servlet.jsp.PageContext;
import admin.taghelpers.HelperFactory;
import org.allbinary.logic.system.security.licensing.LicensingException;
import admin.taghelpers.TagHelperFactoryInterface;

class StoreTagWorkFlowHelperFactory implements TagHelperFactoryInterface {
    private static final CLASSNAME : String = "taghelpers.StoreTagWorkFlowHelper";
    private static final FACTORYNAME : String = "taghelpers.StoreTagWorkFlowHelperFactory";
    public function new() {
    }

    public function getInstanceFor(...args : Dynamic) : Dynamic {
        if (args.length == 2) {
            return this.getInstanceFor_HashMap_PageContext(args[0], args[1]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: getInstance");
    }

    // throws Exception, LicensingException
    public function getInstanceFor_HashMap_PageContext(propertiesHashMap : HashMap<Dynamic, Dynamic>, pageContext : PageContext) : Any {
        return HelperFactory.getInstance(FACTORYNAME, CLASSNAME, propertiesHashMap, pageContext);
    }

}

