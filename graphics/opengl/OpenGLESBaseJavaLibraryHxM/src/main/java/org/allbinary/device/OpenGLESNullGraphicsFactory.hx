// Generated Code Do Not Modify
package org.allbinary.device;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class OpenGLESNullGraphicsFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new OpenGLESGraphics();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : OpenGLESGraphics;
    private static function get_instance() : OpenGLESGraphics { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : OpenGLESGraphics
    #else
    private static final instance : OpenGLESGraphics = new OpenGLESGraphics()
    #end
    ;
    public static function getInstance() : OpenGLESGraphics {
        return OpenGLESNullGraphicsFactory.instance;
    }

    public function new() {
    }
}

