// Generated Code Do Not Modify
package org.platform.opengl;

import javax.microedition.khronos.opengles.GL10;
import javax.microedition.lcdui.Image;
import org.allbinary.platform.opengles.PlatformTextureBaseFactory;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class OpenGLTextureFactory extends PlatformTextureBaseFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new OpenGLTextureFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : OpenGLTextureFactory;
    private static function get_instance() : OpenGLTextureFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : OpenGLTextureFactory
    #else
    private static final instance : OpenGLTextureFactory = new OpenGLTextureFactory()
    #end
    ;
    public static function getInstance() : OpenGLTextureFactory {
        return OpenGLTextureFactory.instance;
    }

    private final gluUtils : OpenGLGLUUtils;
    public function new() {
        super();
        this.gluUtils = OpenGLGLUUtils.getInstance();
    }

    public override function load(gl : GL10, target : Int, level : Int, image : Image, border : Int, flip : Bool) : Void {
        throw new jre.lang.JavaException();
    }

}

