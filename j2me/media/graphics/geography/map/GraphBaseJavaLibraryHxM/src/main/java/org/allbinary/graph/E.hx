// Generated Code Do Not Modify
package org.allbinary.graph;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class E {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_e = new E();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_e : E;
    private static function get_e() : E { ensureJavaStaticFields(); return jvalue_e; }
    private static var e(get, never) : E
    #else
    private static final e : E = new E()
    #end
    ;
    public function newInstance() : E {
        return E.e;
    }

    public function new() {
    }
}

