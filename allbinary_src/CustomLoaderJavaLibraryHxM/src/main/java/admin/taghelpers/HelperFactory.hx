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
import org.allbinary.logic.system.loader.AbeFactory;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.allbinary.logic.system.security.licensing.LicensingException;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class HelperFactory {
    public final logUtil : LogUtil = LogUtil.getInstance();
    public function new() {
    }

    public static function getInstance(...args : Dynamic) : Dynamic {
        if (args.length == 5 && (args[0] == null || Std.isOfType(args[0], AbeClientInformationInterface)) && (args[1] == null || Std.isOfType(args[1], String)) && (args[2] == null || Std.isOfType(args[2], String)) && (args[3] == null || Std.isOfType(args[3], HashMap)) && (args[4] == null || Std.isOfType(args[4], HttpServletRequest))) {
            return HelperFactory.getInstance_AbeClientInformationInterface_String_String_HashMap_HttpServletRequest(args[0], args[1], args[2], args[3], args[4]);
        }
        if (args.length == 5) {
            return HelperFactory.getInstance_AbeClientInformationInterface_String_String_HashMap_PageContext(args[0], args[1], args[2], args[3], args[4]);
        }
        if (args.length == 6) {
            return HelperFactory.getInstance_AbeClientInformationInterface_String_String_HashMap_HashMap_PageContext(args[0], args[1], args[2], args[3], args[4], args[5]);
        }
        if (args.length == 3) {
            return HelperFactory.getInstance_AbeClientInformationInterface_String_String(args[0], args[1], args[2]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: getInstance");
    }

    // throws LicensingException
    public static function getInstance_AbeClientInformationInterface_String_String_HashMap_HttpServletRequest(abeClientInformation : AbeClientInformationInterface, factoryName : String, className : String, hashMap : HashMap<Dynamic, Dynamic>, httpServletRequest : HttpServletRequest) : Any {
        final logUtil : LogUtil = LogUtil.getInstance();
        try {
            var params : haxe.ds.Vector<Any> = haxe.ds.Vector.fromArrayCopy([for (index in 0...2) null]);
            var classes : haxe.ds.Vector<Class<Dynamic>> = haxe.ds.Vector.fromArrayCopy([for (index in 0...2) null]);
            final abeFactory : AbeFactory = AbeFactory.getInstance();
            classes[0] = std.Type.getClass(hashMap);
            classes[1] = abeFactory.getClass(abeClientInformation, "javax.servlet.http.HttpServletRequest");
            params[0] = (cast hashMap : Any);
            params[1] = (cast httpServletRequest : Any);
            var anyType : Any = abeFactory.getInstanceFor(abeClientInformation, className, classes, params);
            return anyType;
        } catch (e : LicensingException) {
            var error : String = "Failed To Get Instance Args: HashMap=" + Std.string(hashMap) + " HttpServletRequest=" + httpServletRequest;
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR)) {
                logUtil.put(error, factoryName + "->HelperFactory", "getInstance(String, String, HashMap, PageContext)", e);
            }
            throw e;
        } catch (e : haxe.Exception) {
            var error : String = "Failed To Get Instance";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR)) {
                logUtil.put(error, factoryName + "->HelperFactory", "getInstance(String, String, HashMap, PageContext)", e);
            }
            return null;
        }
    }

    // throws LicensingException
    public static function getInstance_AbeClientInformationInterface_String_String_HashMap_PageContext(abeClientInformation : AbeClientInformationInterface, factoryName : String, className : String, hashMap : HashMap<Dynamic, Dynamic>, pageContext : PageContext) : Any {
        final logUtil : LogUtil = LogUtil.getInstance();
        try {
            var params : haxe.ds.Vector<Any> = haxe.ds.Vector.fromArrayCopy([for (index in 0...2) null]);
            var classes : haxe.ds.Vector<Class<Dynamic>> = haxe.ds.Vector.fromArrayCopy([for (index in 0...2) null]);
            final abeFactory : AbeFactory = AbeFactory.getInstance();
            classes[0] = std.Type.getClass(hashMap);
            classes[1] = abeFactory.getClass(abeClientInformation, "javax.servlet.jsp.PageContext");
            params[0] = (cast hashMap : Any);
            params[1] = (cast pageContext : Any);
            var anyType : Any = abeFactory.getInstanceFor(abeClientInformation, className, classes, params);
            return anyType;
        } catch (e : LicensingException) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR)) {
                var error : String = "Failed To Get Instance Args: HashMap=" + Std.string(hashMap) + " PageContext=" + pageContext;
                logUtil.put(error, factoryName + "->HelperFactory", "getInstance(String, String, HashMap, PageContext)", e);
            }
            throw e;
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR)) {
                final commonStrings : CommonStrings = CommonStrings.getInstance();
                logUtil.put(commonStrings.EXCEPTION, factoryName + "->HelperFactory", "getInstance(String, String, HashMap, PageContext)", e);
            }
            return null;
        }
    }

    // throws LicensingException
    public static function getInstance_AbeClientInformationInterface_String_String_HashMap_HashMap_PageContext(abeClientInformation : AbeClientInformationInterface, factoryName : String, className : String, hashMap : HashMap<Dynamic, Dynamic>, specialhashMap : HashMap<Dynamic, Dynamic>, pageContext : PageContext) : Any {
        final logUtil : LogUtil = LogUtil.getInstance();
        try {
            var params : haxe.ds.Vector<Any> = haxe.ds.Vector.fromArrayCopy([for (index in 0...3) null]);
            var classes : haxe.ds.Vector<Class<Dynamic>> = haxe.ds.Vector.fromArrayCopy([for (index in 0...3) null]);
            final abeFactory : AbeFactory = AbeFactory.getInstance();
            classes[0] = std.Type.getClass(hashMap);
            classes[1] = std.Type.getClass(specialhashMap);
            classes[2] = abeFactory.getClass(abeClientInformation, "javax.servlet.jsp.PageContext");
            params[0] = (cast hashMap : Any);
            params[1] = (cast specialhashMap : Any);
            params[2] = (cast pageContext : Any);
            var anyType : Any = abeFactory.getInstanceFor(abeClientInformation, className, classes, params);
            return anyType;
        } catch (e : LicensingException) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR)) {
                var error : String = "Failed To Get Instance Args: HashMap=" + Std.string(hashMap) + " PageContext=" + pageContext;
                logUtil.put(error, factoryName + "->HelperFactory", "getInstance(String, String, HashMap, PageContext)", e);
            }
            throw e;
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR)) {
                final commonStrings : CommonStrings = CommonStrings.getInstance();
                logUtil.put(commonStrings.EXCEPTION, factoryName + "->HelperFactory", "getInstance(String, String, HashMap, PageContext)", e);
            }
            return null;
        }
    }

    // throws LicensingException
    public static function getInstance_AbeClientInformationInterface_String_String(abeClientInformation : AbeClientInformationInterface, factoryName : String, className : String) : Any {
        final logUtil : LogUtil = LogUtil.getInstance();
        try {
            var anyType : Any = AbeFactory.getInstance().getInstanceFor(abeClientInformation, className);
            return anyType;
        } catch (e : LicensingException) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR)) {
                final commonStrings : CommonStrings = CommonStrings.getInstance();
                logUtil.put(commonStrings.EXCEPTION, factoryName + "->HelperFactory", "getInstance(String, String, HashMap, PageContext)", e);
            }
            throw e;
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR)) {
                final commonStrings : CommonStrings = CommonStrings.getInstance();
                logUtil.put(commonStrings.EXCEPTION, factoryName + "->HelperFactory", "getInstance(String, String, HashMap, PageContext)", e);
            }
            return null;
        }
    }

}

