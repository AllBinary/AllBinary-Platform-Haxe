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
package org.allbinary.business.context.configuration;

import org.allbinary.data.tree.dom.DomSearchHelper;
import org.allbinary.data.tree.dom.document.DomDocumentHelper;
import org.allbinary.logic.control.crypt.file.CryptFileReader;
import org.allbinary.logic.io.path.AbPath;
import org.w3c.dom.Document;
import org.w3c.dom.Node;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ContextConfigurationInterfaceFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ContextConfigurationInterfaceFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ContextConfigurationInterfaceFactory;
    private static function get_instance() : ContextConfigurationInterfaceFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ContextConfigurationInterfaceFactory
    #else
    private static final instance : ContextConfigurationInterfaceFactory = new ContextConfigurationInterfaceFactory()
    #end
    ;
    public static function getInstance() : ContextConfigurationInterfaceFactory {
        return ContextConfigurationInterfaceFactory.instance;
    }

    public function new() {
    }

    public function getInstanceFor(...args : Dynamic) : Dynamic {
        if (args.length == 1 && (args[0] == null || Std.isOfType(args[0], Document))) {
            return this.getInstanceFor_Document(args[0]);
        }
        if (args.length == 1) {
            return this.getInstanceFor_String(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: getInstance");
    }

    // throws Exception
    public function getInstanceFor_Document(document : Document) : ContextConfigurationInterface {
        final contextConfigurationData : ContextConfigurationData = ContextConfigurationData.getInstance();
        final contextConfigurationNode : Node = DomSearchHelper.getNode(contextConfigurationData.NAME, document.getChildNodes());
        return (cast new ContextConfigurationView(contextConfigurationNode).getContextConfigurationInterface() : ContextConfigurationInterface);
    }

    // throws Exception
    public function getInstanceFor_String(contextName : String) : ContextConfigurationInterface {
        final abPath : AbPath = ContextConfigurationPathUtil.getAbPath(contextName);
        final contextConfigurationData : ContextConfigurationData = ContextConfigurationData.getInstance();
        final documentString : String = new CryptFileReader(contextConfigurationData.UNCRYPTED_EXTENSION, contextConfigurationData.ENCRYPTED_EXTENSION).get(abPath);
        final document : Document = DomDocumentHelper.create(documentString);
        return this.getInstanceFor(document);
    }

}

