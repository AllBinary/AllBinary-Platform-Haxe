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


#if cpp
@:cppFileCode('#include <mutex>')
#end
class XslData {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new XslData();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : XslData;
    private static function get_instance() : XslData { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : XslData
    #else
    private static final instance : XslData = new XslData()
    #end
    ;
    public static function getInstance() : XslData {
        return XslData.instance;
    }

    public function new() {
    }

    public var NAME : String = "XSL_NAME";
    public var ROOT_IMPORT_URI : String = "ROOT_IMPORT_URI";
}

