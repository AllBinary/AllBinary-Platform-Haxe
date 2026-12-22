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
package org.allbinary.logic.visual.transform.template;

import jre.util.HashMap;
//import javax.servlet.jsp.PageContext;
import org.allbinary.data.tables.transform.info.TransformInfoEntity;
import org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.allbinary.logic.visual.transform.info.TransformInfoInterface;
import org.allbinary.logic.visual.transform.info.TransformInfoObjectFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class TransformTemplateFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new TransformTemplateFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : TransformTemplateFactory;
    private static function get_instance() : TransformTemplateFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : TransformTemplateFactory
    #else
    private static final instance : TransformTemplateFactory = new TransformTemplateFactory()
    #end
    ;
    public static function getInstance() : TransformTemplateFactory {
        return TransformTemplateFactory.instance;
    }

    public function new() {
    }

    // throws Exception
    public function getInstanceFor(abeClientInformation : AbeClientInformationInterface, templateName : String, propertiesHashMap : HashMap<Dynamic, Dynamic>, pageContext : PageContext) : TransformTemplateInterface {
        try {
            final transformInfoEntity : TransformInfoEntity = TransformInfoEntityBuilder.getInstance();
            final transformInfoInterface : TransformInfoInterface = transformInfoEntity.get(templateName, propertiesHashMap, pageContext);
            return (cast TransformInfoObjectFactory.getInstance().getInstanceFor(abeClientInformation, transformInfoInterface) : TransformTemplateInterface);
        } catch (e : haxe.Exception) {
            var error : String = "Failed To Get Instance";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR)) {
                this.logUtil.put(error + templateName + "->TemplateFactory", this, "getInstance(viewName, HashMap, PageContext)", e);
            }
            throw e;
        }
    }

}

