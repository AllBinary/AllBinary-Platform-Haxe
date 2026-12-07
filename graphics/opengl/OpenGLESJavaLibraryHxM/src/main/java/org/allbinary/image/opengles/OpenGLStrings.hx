// Generated Code Do Not Modify
package org.allbinary.image.opengles;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class OpenGLStrings {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new OpenGLStrings();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : OpenGLStrings;
    private static function get_instance() : OpenGLStrings { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : OpenGLStrings
    #else
    private static final instance : OpenGLStrings = new OpenGLStrings()
    #end
    ;
    public static function getInstance() : OpenGLStrings {
        return OpenGLStrings.instance;
    }

    public final GL_ERROR_LABEL : String = "GLError: ";
    public final SET : String = "set(GL10)";
    public function new() {
    }
}

