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

import org.allbinary.logic.io.file.CommonDataFileStrings;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ContextConfigurationData {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ContextConfigurationData();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ContextConfigurationData;
    private static function get_instance() : ContextConfigurationData { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ContextConfigurationData
    #else
    private static final instance : ContextConfigurationData = new ContextConfigurationData()
    #end
    ;
    public static function getInstance() : ContextConfigurationData {
        return ContextConfigurationData.instance;
    }

    public function new() {
    }

    public final NAME : String = "CONTEXT_CONFIGURATION_NAME";
    public final UNCRYPTED_EXTENSION : String = CommonDataFileStrings.getInstance().UNCRYPTED_EXTENSION;
    public final ENCRYPTED_EXTENSION : String = CommonDataFileStrings.getInstance().ENCRYPTED_EXTENSION;
}

