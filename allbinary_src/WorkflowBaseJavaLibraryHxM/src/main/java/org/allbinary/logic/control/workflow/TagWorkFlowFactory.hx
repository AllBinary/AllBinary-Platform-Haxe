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
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.system.loader.AbeFactory;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.allbinary.logic.system.security.licensing.LicensingException;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class TagWorkFlowFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new TagWorkFlowFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : TagWorkFlowFactory;
    private static function get_instance() : TagWorkFlowFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : TagWorkFlowFactory
    #else
    private static final instance : TagWorkFlowFactory = new TagWorkFlowFactory()
    #end
    ;
    public static function getInstance() : TagWorkFlowFactory {
        return TagWorkFlowFactory.instance;
    }

    public function new() {
    }

    // throws Exception, LicensingException
    public function getInstanceFor(abeClientInformation : AbeClientInformationInterface, propertiesHashMap : HashMap<Dynamic, Dynamic>, pageContext : PageContext) : WorkFlowInterface {
        try {
            final workFlowClassName : String = (cast propertiesHashMap.get(DynamicObjectData.NAME) : String);
            final params : haxe.ds.Vector<Any> = haxe.ds.Vector.fromArrayCopy([for (index in 0...2) null]);
            final classes : haxe.ds.Vector<Class<Dynamic>> = haxe.ds.Vector.fromArrayCopy([for (index in 0...2) null]);
            classes[0] = std.Type.getClass(propertiesHashMap);
            classes[1] = AbeFactory.getInstance().getClass(abeClientInformation, "javax.servlet.jsp.PageContext");
            params[0] = (cast propertiesHashMap : Any);
            params[1] = (cast pageContext : Any);
            return (cast AbeFactory.getInstance().getInstanceFor(abeClientInformation, workFlowClassName, classes, params) : WorkFlowInterface);
        } catch (e : LicensingException) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR)) {
                final workFlowClassName : String = (cast propertiesHashMap.get(DynamicObjectData.NAME) : String);
                final stringBuffer : StringMaker = new StringMaker();
                stringBuffer.append("Failed To Get Instance: ");
                stringBuffer.append(workFlowClassName);
                stringBuffer.append("->");
                stringBuffer.append(std.Type.getClassName(std.Type.getClass(TagWorkFlowFactory.instance)));
                final commonStrings : CommonStrings = CommonStrings.getInstance();
                this.logUtil.put(Std.string(stringBuffer), this, commonStrings.GET_INSTANCE, e);
            }
            throw e;
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR)) {
                final workFlowClassName : String = (cast propertiesHashMap.get(DynamicObjectData.NAME) : String);
                final stringBuffer : StringMaker = new StringMaker();
                stringBuffer.append("Failed To Get Instance: ");
                stringBuffer.append(workFlowClassName);
                stringBuffer.append("->");
                stringBuffer.append(std.Type.getClassName(std.Type.getClass(TagWorkFlowFactory.instance)));
                final commonStrings : CommonStrings = CommonStrings.getInstance();
                this.logUtil.put(Std.string(stringBuffer), this, commonStrings.GET_INSTANCE, e);
            }
            throw e;
        }
    }

}

