// Generated Code Do Not Modify
package org.allbinary.graphics.opengles;

import javax.microedition.lcdui.Image;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class OpenGLUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new OpenGLUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : OpenGLUtil;
    private static function get_instance() : OpenGLUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : OpenGLUtil
    #else
    private static final instance : OpenGLUtil = new OpenGLUtil()
    #end
    ;
    public static function getInstance() : OpenGLUtil {
        return OpenGLUtil.instance;
    }

    public function addImage(image : Image) : Image {
        return image;
    }

    public function clear() : Void {
    }

    public function addRunnable(runnable : Runnable) : Void {
    }

    public function new() {
    }
}

