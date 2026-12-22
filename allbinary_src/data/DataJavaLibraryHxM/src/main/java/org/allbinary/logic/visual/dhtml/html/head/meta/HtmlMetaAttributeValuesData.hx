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
class HtmlMetaAttributeValuesData {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new HtmlMetaAttributeValuesData();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : HtmlMetaAttributeValuesData;
    private static function get_instance() : HtmlMetaAttributeValuesData { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : HtmlMetaAttributeValuesData
    #else
    private static final instance : HtmlMetaAttributeValuesData = new HtmlMetaAttributeValuesData()
    #end
    ;
    public static function getInstance() : HtmlMetaAttributeValuesData {
        return HtmlMetaAttributeValuesData.instance;
    }

    public function new() {
    }

    public var ABSTRACT : String = "abstract";
    public var DESCRIPTION : String = "description";
    public var KEYWORDS : String = "keywords";
}

