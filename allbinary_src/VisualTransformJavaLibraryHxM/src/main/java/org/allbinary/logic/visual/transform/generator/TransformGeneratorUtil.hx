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
package org.allbinary.logic.visual.transform.generator;

import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.InputOutputTypeData;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.allbinary.logic.visual.transform.TransformFactory;
import org.allbinary.logic.visual.transform.TransformInterface;
import org.allbinary.logic.visual.transform.info.TransformInfoDomNode;
import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface;
import org.allbinary.logic.visual.transform.info.TransformInfoInterface;
import org.allbinary.logic.visual.transform.info.objectConfig.generator.StoreFileGenerator;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class TransformGeneratorUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new TransformGeneratorUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : TransformGeneratorUtil;
    private static function get_instance() : TransformGeneratorUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : TransformGeneratorUtil
    #else
    private static final instance : TransformGeneratorUtil = new TransformGeneratorUtil()
    #end
    ;
    public static function getInstance() : TransformGeneratorUtil {
        return TransformGeneratorUtil.instance;
    }

    public function new() {
    }

    public function generate(...args : Dynamic) : Dynamic {
        if (args.length == 3 && (args[0] == null || Std.isOfType(args[0], AbeClientInformationInterface)) && (args[1] == null || Std.isOfType(args[1], TransformInfoInterface)) && (args[2] == null || Std.isOfType(args[2], TransformInfoInterface))) {
            this.generate_AbeClientInformationInterface_TransformInfoInterface_TransformInfoInterface(args[0], args[1], args[2]);
            return null;
        }
        if (args.length == 3) {
            this.generate_AbeClientInformationInterface_TransformInfoDomNode_TransformInfoInterface(args[0], args[1], args[2]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: generate");
    }

    // throws Exception
    public function generate_AbeClientInformationInterface_TransformInfoInterface_TransformInfoInterface(abeClientInformation : AbeClientInformationInterface, transformInfoInterface : TransformInfoInterface, ownerTransformInfoInterface : TransformInfoInterface) : Void {
        try {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                this.logUtil.putF("Generating View: " + transformInfoInterface.getName(), this, "generate()");
            }
            var componentInterface : TransformInterface = TransformFactory.getInstance().getInstanceFor(abeClientInformation, transformInfoInterface.getName(), ownerTransformInfoInterface);
            var result : String = componentInterface.view();
            var httpTransformInfoInterface : TransformInfoHttpInterface = (cast componentInterface.getTransformInfoInterface() : TransformInfoHttpInterface);
            var inputOutputTypeData : InputOutputTypeData = InputOutputTypeData.getInstance();
            if (result.indexOf("<HTML>") >= 0) {
                httpTransformInfoInterface.getPropertiesHashMap().put(inputOutputTypeData.NAME, inputOutputTypeData.DEFAULT);
            } else {
                httpTransformInfoInterface.getPropertiesHashMap().put(inputOutputTypeData.NAME, inputOutputTypeData.DEFAULT_FRAGMENT);
            }
            new StoreFileGenerator(componentInterface.getTransformInfoInterface()).process(result);
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil.put("Failed to generate a view", this, "generate()", e);
            }
            throw e;
        }
    }

    // throws Exception
    public function generate_AbeClientInformationInterface_TransformInfoDomNode_TransformInfoInterface(abeClientInformation : AbeClientInformationInterface, transformInfoDomNode : TransformInfoDomNode, ownerTransformInfoInterface : TransformInfoInterface) : Void {
        this.generate(abeClientInformation, transformInfoDomNode.getTransformInfoInterface(), ownerTransformInfoInterface);
    }

}

