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
import org.allbinary.logic.string.StringValidationUtil;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.allbinary.logic.visual.transform.info.TransformInfoInterface;
import org.w3c.dom.Document;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class TransformInfoObjectConfigAndManipulatorFactory extends TransformInfoObjectConfigAndManipulatorFactoryBase {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new TransformInfoObjectConfigAndManipulatorFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil;
    #if cpp
    private static var jvalue_instance : TransformInfoObjectConfigAndManipulatorFactory;
    private static function get_instance() : TransformInfoObjectConfigAndManipulatorFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : TransformInfoObjectConfigAndManipulatorFactory
    #else
    private static final instance : TransformInfoObjectConfigAndManipulatorFactory = new TransformInfoObjectConfigAndManipulatorFactory()
    #end
    ;
    public static function getInstance() : TransformInfoObjectConfigAndManipulatorFactory {
        return TransformInfoObjectConfigAndManipulatorFactory.instance;
    }

    public function new() {
        super();
        this.logUtil = LogUtil.getInstance();
    }

    public override function getInstanceFor(...args : Dynamic) : Dynamic {
        if (args.length == 3 && (args[0] == null || Std.isOfType(args[0], AbeClientInformationInterface)) && (args[1] == null || Std.isOfType(args[1], TransformInfoInterface)) && (args[2] == null || Std.isOfType(args[2], AbPath))) {
            return this.getInstanceFor_AbeClientInformationInterface_TransformInfoInterface_AbPath(args[0], args[1], args[2]);
        }
        if (args.length == 2 && (args[0] == null || Std.isOfType(args[0], AbeClientInformationInterface)) && (args[1] == null || Std.isOfType(args[1], TransformInfoInterface))) {
            return this.getInstanceFor_AbeClientInformationInterface_TransformInfoInterface(args[0], args[1]);
        }
        if (args.length == 3 && (args[0] == null || Std.isOfType(args[0], AbeClientInformationInterface)) && (args[1] == null || Std.isOfType(args[1], TransformInfoInterface)) && (args[2] == null || Std.isOfType(args[2], Document))) {
            return this.getInstanceFor_AbeClientInformationInterface_TransformInfoInterface_Document(args[0], args[1], args[2]);
        }
        return super.getInstanceFor(...args);
    }

    // throws Exception
    public override function getInstanceFor_AbeClientInformationInterface_TransformInfoInterface_AbPath(abeClientInformation : AbeClientInformationInterface, transformInfoInterface : TransformInfoInterface, objectConfigFileAbPath : AbPath) : TransformInfoObjectConfigInterface {
        try {
            var data : String = new CryptFileReader(TransformInfoObjectConfigData.getInstance().UNCRYPTED_EXTENSION, TransformInfoObjectConfigData.getInstance().ENCRYPTED_EXTENSION).get(objectConfigFileAbPath);
            return this.getInstanceFor(abeClientInformation, transformInfoInterface, DomDocumentHelper.create(data));
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR)) {
                this.logUtil.put("Could Not Load Object Config", getInstance(), this.commonStrings.GET_INSTANCE, e);
            }
            throw e;
        }
    }

    // throws Exception
    public override function getInstanceFor_AbeClientInformationInterface_TransformInfoInterface(abeClientInformation : AbeClientInformationInterface, transformInfoInterface : TransformInfoInterface) : TransformInfoObjectConfigInterface {
        try {
            var stringValidationUtil : StringValidationUtil = StringValidationUtil.getInstance();
            if (transformInfoInterface != null && !stringValidationUtil.isEmpty(transformInfoInterface.getStoreName())) {
                return (cast new GenericStoreTransformInfoObjectConfig(abeClientInformation, transformInfoInterface) : TransformInfoObjectConfigInterface);
            } else {
                return (cast new TransformInfoObjectConfig(transformInfoInterface) : TransformInfoObjectConfigInterface);
            }
        } catch (e : haxe.Exception) {
            var error : String = "Failed To Get Instance: ";
            if (transformInfoInterface != null) {
                error = error + transformInfoInterface.getName();
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR)) {
                this.logUtil.put(commonStrings.EXCEPTION, getInstance(), commonStrings.GET_INSTANCE, e);
            }
            throw e;
        }
    }

    // throws Exception
    public override function getInstanceFor_AbeClientInformationInterface_TransformInfoInterface_Document(abeClientInformation : AbeClientInformationInterface, transformInfoInterface : TransformInfoInterface, document : Document) : TransformInfoObjectConfigInterface {
        try {
            var stringValidationUtil : StringValidationUtil = StringValidationUtil.getInstance();
            if (transformInfoInterface != null && !stringValidationUtil.isEmpty(transformInfoInterface.getStoreName())) {
                return (cast new GenericStoreTransformInfoObjectConfig(abeClientInformation, transformInfoInterface, document) : TransformInfoObjectConfigInterface);
            } else {
                return (cast new TransformInfoObjectConfig(transformInfoInterface, document) : TransformInfoObjectConfigInterface);
            }
        } catch (e : haxe.Exception) {
            var error : String = "Failed To Get Instance: ";
            if (transformInfoInterface != null) {
                error = error + transformInfoInterface.getName();
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR)) {
                this.logUtil.put(commonStrings.EXCEPTION, getInstance(), "getInstance(document)", e);
            }
            throw e;
        }
    }

}

