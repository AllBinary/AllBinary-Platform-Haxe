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
class HtmlMetaAttributeDataFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new HtmlMetaAttributeDataFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : HtmlMetaAttributeDataFactory;
    private static function get_instance() : HtmlMetaAttributeDataFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : HtmlMetaAttributeDataFactory
    #else
    private static final instance : HtmlMetaAttributeDataFactory = new HtmlMetaAttributeDataFactory()
    #end
    ;
    public static function getInstance() : HtmlMetaAttributeDataFactory {
        return HtmlMetaAttributeDataFactory.instance;
    }

    public function new() {
    }

    public var NAME : HtmlMetaAttributeData = new HtmlMetaAttributeData(0, "HTMLMETA_ATTRIBUTE_NAME");
    public var HTTP_EQUIV : HtmlMetaAttributeData = new HtmlMetaAttributeData(1, "HTMLMETA_ATTRIBUTE_HTTPEQUIV");
    public var CONTENT : HtmlMetaAttributeData = new HtmlMetaAttributeData(2, "HTMLMETA_ATTRIBUTE_CONTENT");
}

