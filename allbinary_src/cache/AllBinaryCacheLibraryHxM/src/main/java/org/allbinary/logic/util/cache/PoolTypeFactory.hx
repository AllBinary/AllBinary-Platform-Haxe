// Generated Code Do Not Modify
package org.allbinary.logic.util.cache;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class PoolTypeFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new PoolTypeFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : PoolTypeFactory;
    private static function get_instance() : PoolTypeFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : PoolTypeFactory
    #else
    private static final instance : PoolTypeFactory = new PoolTypeFactory()
    #end
    ;
    public static function getInstance() : PoolTypeFactory {
        return PoolTypeFactory.instance;
    }

    public var VECTOR_POOL : PoolType = new PoolType(CacheTypeFactory.getInstance().NO_CACHE);
    public function new() {
    }
}

