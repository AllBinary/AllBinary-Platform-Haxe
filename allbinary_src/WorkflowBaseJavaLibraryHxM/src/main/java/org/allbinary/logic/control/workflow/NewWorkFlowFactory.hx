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
package org.allbinary.logic.control.workflow;

import jre.util.HashMap;
//import javax.servlet.jsp.PageContext;
import org.allbinary.business.DynamicObjectData;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.system.loader.AbeFactory;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.allbinary.logic.system.security.licensing.LicensingException;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class NewWorkFlowFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new NewWorkFlowFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : NewWorkFlowFactory;
    private static function get_instance() : NewWorkFlowFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : NewWorkFlowFactory
    #else
    private static final instance : NewWorkFlowFactory = new NewWorkFlowFactory()
    #end
    ;
    public static function getInstance() : NewWorkFlowFactory {
        return NewWorkFlowFactory.instance;
    }

    public function new() {
    }

    public function getInstanceFor(...args : Dynamic) : Dynamic {
        if (args.length == 3) {
            return this.getInstanceFor_AbeClientInformationInterface_HashMap_PageContext(args[0], args[1], args[2]);
        }
        if (args.length == 2) {
            return this.getInstanceFor_AbeClientInformationInterface_String(args[0], args[1]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: getInstance");
    }

    // throws Exception, LicensingException
    public function getInstanceFor_AbeClientInformationInterface_HashMap_PageContext(abeClientInformation : AbeClientInformationInterface, hashMap : HashMap<Dynamic, Dynamic>, pageContext : PageContext) : WorkFlowInterface {
        try {
            final className : String = (cast hashMap.get(DynamicObjectData.NAME) : String);
            final params : haxe.ds.Vector<Any> = haxe.ds.Vector.fromArrayCopy([for (index in 0...2) null]);
            final classes : haxe.ds.Vector<Class<Dynamic>> = haxe.ds.Vector.fromArrayCopy([for (index in 0...2) null]);
            classes[0] = std.Type.getClass(hashMap);
            classes[1] = AbeFactory.getInstance().getClass(abeClientInformation, "javax.servlet.jsp.PageContext");
            params[0] = (cast hashMap : Any);
            params[1] = (cast pageContext : Any);
            final anyType : Any = AbeFactory.getInstance().getInstanceFor(abeClientInformation, className, classes, params);
            return (cast new WorkFlowWrapper(anyType) : WorkFlowInterface);
        } catch (e : LicensingException) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR)) {
                final commonStrings : CommonStrings = CommonStrings.getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, "getInstance(HashMap)", e);
            }
            throw e;
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR)) {
                final commonStrings : CommonStrings = CommonStrings.getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, "getInstance(HashMap)", e);
            }
            throw e;
        }
    }

    // throws Exception, LicensingException
    public function getInstanceFor_AbeClientInformationInterface_String(abeClientInformation : AbeClientInformationInterface, className : String) : WorkFlowInterface {
        try {
            final stringUtil : StringUtil = StringUtil.getInstance();
            if (className != null && Reflect.compare(className, stringUtil.EMPTY_STRING) != 0) {
                final anyType : Any = AbeFactory.getInstance().getInstanceFor(abeClientInformation, className, null, null);
                return (cast new WorkFlowWrapper(anyType) : WorkFlowInterface);
            } else {
                throw new jre.lang.JavaException("No WorkFlow ClassName");
            }
        } catch (e : LicensingException) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR)) {
                final commonStrings : CommonStrings = CommonStrings.getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            throw e;
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR)) {
                final commonStrings : CommonStrings = CommonStrings.getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            throw e;
        }
    }

}

