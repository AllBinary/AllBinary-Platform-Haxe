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

interface TagHelperFactoryInterface {
    function getInstanceFor(...args : Dynamic) : Dynamic;

    // throws Exception, LicensingException
    function getInstanceFor_HashMap_PageContext(hashMap : HashMap<Dynamic, Dynamic>, pageContext : PageContext) : Any;

}

