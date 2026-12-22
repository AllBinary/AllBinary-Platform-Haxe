// Generated Code Do Not Modify
package org.allbinary.logic.util.cache;

import org.allbinary.logic.string.StringUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class CacheTypeFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new CacheTypeFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : CacheTypeFactory;
    private static function get_instance() : CacheTypeFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : CacheTypeFactory
    #else
    private static final instance : CacheTypeFactory = new CacheTypeFactory()
    #end
    ;
    public static function getInstance() : CacheTypeFactory {
        return CacheTypeFactory.instance;
    }

    public var NO_CACHE : CacheType = new CacheType(StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING);
    public var CACHE : CacheType = new CacheType(StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING);
    public var SET : CacheType = new CacheType(StringUtil.getInstance().EMPTY_STRING, "Set");
    public var CACHE_VECTOR : CacheType = new CacheType(StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING);
    public function new() {
    }
}

