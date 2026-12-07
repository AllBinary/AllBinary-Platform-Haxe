// Generated Code Do Not Modify
package org.allbinary.graphics.opengles;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class NullOpenGLProcessorFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new OpenGLProcessor();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : OpenGLProcessor;
    private static function get_instance() : OpenGLProcessor { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : OpenGLProcessor
    #else
    private static final instance : OpenGLProcessor = new OpenGLProcessor()
    #end
    ;
    public static function getInstance() : OpenGLProcessor {
        return NullOpenGLProcessorFactory.instance;
    }

    public function new() {
    }
}

