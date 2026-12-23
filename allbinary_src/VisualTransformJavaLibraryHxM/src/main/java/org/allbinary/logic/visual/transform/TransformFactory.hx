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
package org.allbinary.logic.visual.transform;

import jre.util.HashMap;
//import javax.servlet.jsp.PageContext;
import org.allbinary.data.tables.transform.info.TransformInfoEntity;
import org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.allbinary.logic.visual.transform.info.TransformInfoData;
import org.allbinary.logic.visual.transform.info.TransformInfoHttpFactory;
import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface;
import org.allbinary.logic.visual.transform.info.TransformInfoInterface;
import org.allbinary.logic.visual.transform.info.TransformInfoObjectFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class TransformFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new TransformFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : TransformFactory;
    private static function get_instance() : TransformFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : TransformFactory
    #else
    private static final instance : TransformFactory = new TransformFactory()
    #end
    ;
    public static function getInstance() : TransformFactory {
        return TransformFactory.instance;
    }

    public function new() {
    }

    public final commonStrings : CommonStrings = CommonStrings.getInstance();
    public function getInstanceFor(...args : Dynamic) : Dynamic {
        if (args.length == 3 && (args[0] == null || Std.isOfType(args[0], AbeClientInformationInterface)) && (args[1] == null || Std.isOfType(args[1], String)) && (args[2] == null || Std.isOfType(args[2], TransformInfoInterface))) {
            return this.getInstanceFor_AbeClientInformationInterface_String_TransformInfoInterface(args[0], args[1], args[2]);
        }
        if (args.length == 3) {
            return this.getInstanceFor_AbeClientInformationInterface_HashMap_PageContext(args[0], args[1], args[2]);
        }
        if (args.length == 2) {
            return this.getInstanceFor_AbeClientInformationInterface_TransformInfoInterface(args[0], args[1]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: getInstance");
    }

    // throws Exception
    public function getInstanceFor_AbeClientInformationInterface_String_TransformInfoInterface(abeClientInformation : AbeClientInformationInterface, viewName : String, ownerTransformInfoInterface : TransformInfoInterface) : TransformInterface {
        try {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY)) {
                this.logUtil.putF("Creating Transform: " + viewName, this, this.commonStrings.GET_INSTANCE);
            }
            var ownerTransformInfoHttpInterface : TransformInfoHttpInterface = (cast ownerTransformInfoInterface : TransformInfoHttpInterface);
            var transformInfoEntity : TransformInfoEntity = TransformInfoEntityBuilder.getInstance();
            var transformInfoInterface : TransformInfoInterface = transformInfoEntity.get(viewName, ownerTransformInfoHttpInterface.getPropertiesHashMap(), ownerTransformInfoHttpInterface.getPageContext());
            if (transformInfoInterface == null) {
                throw new jre.lang.JavaException("No Such View In DB: " + viewName);
            }
            transformInfoInterface.setChild();
            final anyType : Any = TransformInfoObjectFactory.getInstance().getInstanceFor(abeClientInformation, transformInfoInterface);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY)) {
                this.logUtil.putF("Created Transform: " + viewName, this, this.commonStrings.GET_INSTANCE);
            }
            return (cast anyType : TransformInterface);
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR)) {
                this.logUtil.put(commonStrings.EXCEPTION, this, this.commonStrings.GET_INSTANCE, e);
            }
            throw e;
        }
    }

    // throws Exception
    public function getInstanceFor_AbeClientInformationInterface_HashMap_PageContext(abeClientInformation : AbeClientInformationInterface, propertiesHashMap : HashMap<Dynamic, Dynamic>, pageContext : PageContext) : TransformInterface {
        try {
            final transformInfoData : TransformInfoData = TransformInfoData.getInstance();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY)) {
                this.logUtil.putF("Creating Transform: " + propertiesHashMap.get(transformInfoData.NAME), this, this.commonStrings.GET_INSTANCE);
            }
            final transformInfoEntity : TransformInfoEntity = TransformInfoEntityBuilder.getInstance();
            var transformInfoInterface : TransformInfoInterface = transformInfoEntity.get((cast propertiesHashMap.get(transformInfoData.NAME) : String), propertiesHashMap, pageContext);
            if (transformInfoInterface != null) {
                transformInfoInterface.override_(propertiesHashMap);
            } else {
                transformInfoInterface = (cast TransformInfoHttpFactory.getInstance(propertiesHashMap, pageContext) : TransformInfoInterface);
            }
            final anyType : Any = TransformInfoObjectFactory.getInstance().getInstanceFor(abeClientInformation, transformInfoInterface);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY)) {
                this.logUtil.putF("Created Transform: " + propertiesHashMap.get(transformInfoData.NAME), this, this.commonStrings.GET_INSTANCE);
            }
            return (cast anyType : TransformInterface);
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR)) {
                var stringBuffer : StringMaker = new StringMaker();
                stringBuffer.append("Failed To Get Instance: ");
                stringBuffer.append((cast propertiesHashMap.get(TransformInfoData.getInstance().NAME) : String));
                stringBuffer.append("->TransformFactory");
                this.logUtil.put(Std.string(stringBuffer), this, this.commonStrings.GET_INSTANCE, e);
            }
            throw e;
        }
    }

    // throws Exception
    public function getInstanceFor_AbeClientInformationInterface_TransformInfoInterface(abeClientInformation : AbeClientInformationInterface, transformInfoInterface : TransformInfoInterface) : TransformInterface {
        try {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY)) {
                this.logUtil.putF("Creating Transform: " + transformInfoInterface.getName(), this, "getInstance(TransformInfoInterface)");
            }
            final anyType : Any = TransformInfoObjectFactory.getInstance().getInstanceFor(abeClientInformation, transformInfoInterface);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY)) {
                this.logUtil.putF("Created Transform: " + transformInfoInterface.getName(), this, "getInstance(TransformInfoInterface)");
            }
            return (cast anyType : TransformInterface);
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR)) {
                this.logUtil.put(commonStrings.EXCEPTION, this, "getInstance(TransformInfoInterface)", e);
            }
            throw e;
        }
    }

}

