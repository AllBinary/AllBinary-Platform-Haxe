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
package org.allbinary.logic.visual.transform.info.objectConfig;

import org.allbinary.data.tree.dom.document.DomDocumentHelper;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.control.crypt.file.CryptFileReader;
import org.allbinary.logic.io.path.AbPath;
import org.allbinary.logic.visual.transform.info.TransformInfoInterface;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class TransformInfoObjectConfigNoManipulationFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new TransformInfoObjectConfigNoManipulationFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : TransformInfoObjectConfigNoManipulationFactory;
    private static function get_instance() : TransformInfoObjectConfigNoManipulationFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : TransformInfoObjectConfigNoManipulationFactory
    #else
    private static final instance : TransformInfoObjectConfigNoManipulationFactory = new TransformInfoObjectConfigNoManipulationFactory()
    #end
    ;
    public static function getInstance() : TransformInfoObjectConfigNoManipulationFactory {
        return TransformInfoObjectConfigNoManipulationFactory.instance;
    }

    public function new() {
    }

    // throws Exception
    public function getInstanceFor(transformInfoInterface : TransformInfoInterface, objectConfigFileAbPath : AbPath) : TransformInfoObjectConfigInterface {
        try {
            final transformInfoObjectConfigData : TransformInfoObjectConfigData = TransformInfoObjectConfigData.getInstance();
            var data : String = new CryptFileReader(transformInfoObjectConfigData.UNCRYPTED_EXTENSION, transformInfoObjectConfigData.getInstanceFor().ENCRYPTED_EXTENSION).get(objectConfigFileAbPath);
            return new TransformInfoObjectConfig(transformInfoInterface, DomDocumentHelper.create(data));
        } catch (e : haxe.Exception) {
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR)) {
                this.logUtil.put("Could Not Load Object Config", this, commonStrings.GET_INSTANCE, e);
            }
            throw e;
        }
    }

}

