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
package org.allbinary.logic.visual.dhtml.html.head.meta;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class HtmlMetasData {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new HtmlMetasData();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : HtmlMetasData;
    private static function get_instance() : HtmlMetasData { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : HtmlMetasData
    #else
    private static final instance : HtmlMetasData = new HtmlMetasData()
    #end
    ;
    public function new() {
    }

    public static function getInstance() : HtmlMetasData {
        return HtmlMetasData.instance;
    }

    public var NAME : String = "HTMLMETAS_NAME";
}

