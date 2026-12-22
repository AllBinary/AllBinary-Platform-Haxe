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
package views.business.context.modules.storefront.customizer;

import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.allbinary.logic.visual.transform.generator.TransformGeneratorUtil;
import org.allbinary.logic.visual.transform.info.TransformInfo;
import org.allbinary.logic.visual.transform.info.TransformInfoInterface;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class StoreCustomizerComponentUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new StoreCustomizerComponentUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : StoreCustomizerComponentUtil;
    private static function get_instance() : StoreCustomizerComponentUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : StoreCustomizerComponentUtil
    #else
    private static final instance : StoreCustomizerComponentUtil = new StoreCustomizerComponentUtil()
    #end
    ;
    public static function getInstance() : StoreCustomizerComponentUtil {
        return StoreCustomizerComponentUtil.instance;
    }

    public function new() {
    }

    public function generate(...args : Dynamic) : Dynamic {
        if (args.length == 2) {
            return this.generate_AbeClientInformationInterface_TransformInfoInterface(args[0], args[1]);
        }
        if (args.length == 3) {
            this.generate_AbeClientInformationInterface_TransformInfoInterface_BasicArrayList(args[0], args[1], args[2]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: generate");
    }

    // throws Exception
    public function generate_AbeClientInformationInterface_TransformInfoInterface(abeClientInformation : AbeClientInformationInterface, transformInfoInterface : TransformInfoInterface) : String {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            this.logUtil.putF("Generating Modified Views For: " + transformInfoInterface.getName(), this, "generateModifiedViews()");
        }
        final customizerUtil : CustomizerUtil = CustomizerUtil.getInstance();
        var allCustomizedViews : BasicArrayList = customizerUtil.getTransformInfoObjectConfigGroupComponentNodes(transformInfoInterface);
        final size : Int = allCustomizedViews.size();
        for (index in 0...size) {
            var nextTransformInfoInterface : TransformInfo = (cast allCustomizedViews.get(index) : TransformInfo);
            var allViewsToBeModified : BasicArrayList = customizerUtil.getTransformInfoObjectConfigComponentNodesToCustomize(transformInfoInterface, nextTransformInfoInterface);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                this.logUtil.putF("View or component that was modified by a Customizer: " + nextTransformInfoInterface.getName(), this, "generateModifiedViews()");
            }
            this.generate(abeClientInformation, transformInfoInterface, allViewsToBeModified);
        }
        return StringUtil.getInstance().EMPTY_STRING;
    }

    // throws Exception
    private function generate_AbeClientInformationInterface_TransformInfoInterface_BasicArrayList(abeClientInformation : AbeClientInformationInterface, transformInfoInterface : TransformInfoInterface, allViewsToBeModifiedVector : BasicArrayList) : Void {
        final customizerUtil : CustomizerUtil = CustomizerUtil.getInstance();
        final size : Int = allViewsToBeModifiedVector.size();
        for (index in 0...size) {
            var nextTransformInfoInterface : TransformInfo = (cast allViewsToBeModifiedVector.get(index) : TransformInfo);
            var specifiedTransformInfoInterface : TransformInfoInterface = customizerUtil.getTransformInfoInterfaceToCustomize(transformInfoInterface, nextTransformInfoInterface);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                this.logUtil.putF("Retrieved: " + specifiedTransformInfoInterface.getName(), this, "generateModifiedViews()");
            }
            TransformGeneratorUtil.getInstance().generate(abeClientInformation, nextTransformInfoInterface, specifiedTransformInfoInterface);
        }
    }

}

