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

import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.allbinary.logic.visual.transform.info.TransformInfoDomNode;
import org.allbinary.logic.visual.transform.info.TransformInfoInterface;
import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class TransformsGeneratorUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new TransformsGeneratorUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : TransformsGeneratorUtil;
    private static function get_instance() : TransformsGeneratorUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : TransformsGeneratorUtil
    #else
    private static final instance : TransformsGeneratorUtil = new TransformsGeneratorUtil()
    #end
    ;
    public static function getInstance() : TransformsGeneratorUtil {
        return TransformsGeneratorUtil.instance;
    }

    public function new() {
    }

    public function generateComponentsFromObjectConfig(...args : Dynamic) : Dynamic {
        if (args.length == 3) {
            return this.generateComponentsFromObjectConfig_AbeClientInformationInterface_TransformInfoInterface_String(args[0], args[1], args[2]);
        }
        if (args.length == 4) {
            return this.generateComponentsFromObjectConfig_AbeClientInformationInterface_TransformInfoObjectConfigInterface_TransformInfoInterface_String(args[0], args[1], args[2], args[3]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: generateComponentsFromObjectConfig");
    }

    // throws Exception
    public function generateComponentsFromObjectConfig_AbeClientInformationInterface_TransformInfoInterface_String(abeClientInformation : AbeClientInformationInterface, transformInfoInterface : TransformInfoInterface, group : String) : String {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            this.logUtil.putF("Started Group: " + group, this, "generateComponentsFromObjectConfig(2)");
        }
        var transformInfoObjectConfigInterface : TransformInfoObjectConfigInterface = transformInfoInterface.getObjectConfigInterface();
        var result : String = this.generateComponentsFromObjectConfig_AbeClientInformationInterface_TransformInfoObjectConfigInterface_TransformInfoInterface_String(abeClientInformation, transformInfoObjectConfigInterface, transformInfoInterface, group);
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            this.logUtil.putF("End Group: " + group, this, "generateComponentsFromObjectConfig(2)");
        }
        return result;
    }

    // throws Exception
    public function generateComponentsFromObjectConfig_AbeClientInformationInterface_TransformInfoObjectConfigInterface_TransformInfoInterface_String(abeClientInformation : AbeClientInformationInterface, transformInfoObjectConfigInterface : TransformInfoObjectConfigInterface, transformInfoInterface : TransformInfoInterface, group : String) : String {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            this.logUtil.putF("Started Group: " + group, this, "generateComponentsFromObjectConfig()");
        }
        var transformInfoObjectConfigComponentVector : BasicArrayList = transformInfoObjectConfigInterface.getTransformsGroup(group);
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            var stringBuffer : StringMaker = new StringMaker();
            stringBuffer.append("Processing ");
            stringBuffer.appendint(transformInfoObjectConfigComponentVector.size());
            stringBuffer.append(" Components Group: ");
            stringBuffer.append(group);
            this.logUtil.putF(Std.string(stringBuffer), this, "generateComponentsFromObjectConfig()");
        }
        if (transformInfoObjectConfigComponentVector.size() < 1) {
            throw new jre.lang.JavaException("No Pages Generated For Template.");
        }
        final size : Int = transformInfoObjectConfigComponentVector.size();
        for (index in 0...size) {
            var transformInfoObjectConfigComponent : TransformInfoDomNode = (cast transformInfoObjectConfigComponentVector.get(index) : TransformInfoDomNode);
            TransformGeneratorUtil.getInstance().generate(abeClientInformation, transformInfoObjectConfigComponent, transformInfoInterface);
        }
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            this.logUtil.putF("Done Group: " + group, this, "generateComponentsFromObjectConfig()");
        }
        var stringBuffer : StringMaker = new StringMaker();
        stringBuffer.append("<!-- Generated all template views successfully for View: ");
        stringBuffer.append(transformInfoInterface.getName());
        stringBuffer.append("-->");
        return Std.string(stringBuffer);
    }

}

