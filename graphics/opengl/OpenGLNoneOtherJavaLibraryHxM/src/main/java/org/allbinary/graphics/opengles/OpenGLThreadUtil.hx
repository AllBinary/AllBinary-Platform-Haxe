// Generated Code Do Not Modify
package org.allbinary.graphics.opengles;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class OpenGLThreadUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new OpenGLThreadUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : OpenGLThreadUtil;
    private static function get_instance() : OpenGLThreadUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : OpenGLThreadUtil
    #else
    private static final instance : OpenGLThreadUtil = new OpenGLThreadUtil()
    #end
    ;
    public static function getInstance() : OpenGLThreadUtil {
        return OpenGLThreadUtil.instance;
    }

    public function set(glSurfaceView : Any) : Void {
    }

    public function onPause() : Void {
    }

    public function onResume() : Void {
    }

    public function new() {
    }
}

