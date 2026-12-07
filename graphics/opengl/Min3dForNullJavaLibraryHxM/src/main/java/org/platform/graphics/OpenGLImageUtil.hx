// Generated Code Do Not Modify
package org.platform.graphics;

import org.allbinary.image.opengles.OpenGLImageUtilBase;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class OpenGLImageUtil extends OpenGLImageUtilBase {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new OpenGLImageUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : OpenGLImageUtil;
    private static function get_instance() : OpenGLImageUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : OpenGLImageUtil
    #else
    private static final instance : OpenGLImageUtil = new OpenGLImageUtil()
    #end
    ;
    public static function getInstance() : OpenGLImageUtil {
        return OpenGLImageUtil.instance;
    }

    public function new() {
        super();
    }
}

