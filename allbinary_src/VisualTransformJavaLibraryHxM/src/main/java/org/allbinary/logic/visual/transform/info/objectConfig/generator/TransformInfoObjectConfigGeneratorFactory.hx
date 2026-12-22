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
package org.allbinary.logic.visual.transform.info.objectConfig.generator;

import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.InputOutputTypeData;
import org.allbinary.logic.visual.transform.info.TransformInfoInterface;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class TransformInfoObjectConfigGeneratorFactory implements TransformInfoObjectConfigGeneratorFactoryInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new TransformInfoObjectConfigGeneratorFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : TransformInfoObjectConfigGeneratorFactory;
    private static function get_instance() : TransformInfoObjectConfigGeneratorFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : TransformInfoObjectConfigGeneratorFactory
    #else
    private static final instance : TransformInfoObjectConfigGeneratorFactory = new TransformInfoObjectConfigGeneratorFactory()
    #end
    ;
    public static function getInstance() : TransformInfoObjectConfigGeneratorFactory {
        return TransformInfoObjectConfigGeneratorFactory.instance;
    }

    public function new() {
    }

    // throws Exception
    public function getInstanceFor(transformInfoInterface : TransformInfoInterface) : TransformInfoObjectConfigGenerator {
        var type : String = (cast transformInfoInterface.getObjectConfigInterface().getOutputTypeName() : String);
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            this.logUtil.putF("Generating Instance for type: " + type, this, commonStrings.GET_INSTANCE);
        }
        if (type == null || Reflect.compare(type, InputOutputTypeData.getInstance().RESPONSE) == 0 || transformInfoInterface.isChild()) {
            return new BasicGenerator();
        } else if (Reflect.compare(type, InputOutputTypeData.getInstance().FILE) == 0) {
            return new StoreFileGenerator(transformInfoInterface);
        } else {
            throw new jre.lang.JavaException("No Such TransformInfoObjectConfigGenerator Type");
        }
    }

}

