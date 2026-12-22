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
class HtmlMetaData {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new HtmlMetaData();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : HtmlMetaData;
    private static function get_instance() : HtmlMetaData { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : HtmlMetaData
    #else
    private static final instance : HtmlMetaData = new HtmlMetaData()
    #end
    ;
    public function new() {
    }

    public static function getInstance() : HtmlMetaData {
        return HtmlMetaData.instance;
    }

    public var NAME : String = "HTMLMETA_NAME";
    public var LABEL : String = "HTMLMETA_LABEL";
    public var VALUE : String = "meta";
}

