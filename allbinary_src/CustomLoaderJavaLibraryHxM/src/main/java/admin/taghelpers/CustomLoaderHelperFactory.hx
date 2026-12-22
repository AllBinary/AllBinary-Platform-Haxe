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
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.allbinary.logic.system.security.licensing.LicensingException;
import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory;

class CustomLoaderHelperFactory implements TagHelperFactoryInterface {
    private static final CLASSNAME : String = "admin.taghelpers.CustomLoaderHelper";
    private static final FACTORYNAME : String = "CustomLoaderHelperFactory";
    public function new() {
    }

    public function getInstanceFor(...args : Dynamic) : Dynamic {
        if (args.length == 2) {
            return this.getInstanceFor_HashMap_PageContext(args[0], args[1]);
        }
        if (args.length == 1) {
            return this.getInstanceFor_AbeClientInformationInterface(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: getInstance");
    }

    // throws LicensingException
    public function getInstanceFor_HashMap_PageContext(hashMap : HashMap<Dynamic, Dynamic>, pageContext : PageContext) : Any {
        final abeClientInformation : AbeClientInformationInterface = ServiceClientInformationInterfaceFactory.getInstance();
        return HelperFactory.getInstance(abeClientInformation, FACTORYNAME, CLASSNAME, hashMap, pageContext);
    }

    // throws LicensingException
    public function getInstanceFor_AbeClientInformationInterface(abeClientInformation : AbeClientInformationInterface) : Any {
        return HelperFactory.getInstance(abeClientInformation, FACTORYNAME, CustomLoaderHelperFactory.CLASSNAME);
    }

}

