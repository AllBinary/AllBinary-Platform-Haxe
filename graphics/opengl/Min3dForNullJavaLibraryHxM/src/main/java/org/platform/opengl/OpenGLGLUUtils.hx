// Generated Code Do Not Modify
package org.platform.opengl;

import jre.nio.ByteBuffer;
import javax.microedition.khronos.opengles.GL10;
import org.allbinary.graphics.OpenGLBitmap;
import org.allbinary.image.opengles.OpenGLESImage;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class OpenGLGLUUtils {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new OpenGLGLUUtils();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : OpenGLGLUUtils;
    private static function get_instance() : OpenGLGLUUtils { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : OpenGLGLUUtils
    #else
    private static final instance : OpenGLGLUUtils = new OpenGLGLUUtils()
    #end
    ;
    public static function getInstance() : OpenGLGLUUtils {
        return OpenGLGLUUtils.instance;
    }

    public function makeByteBuffer(bmp : OpenGLBitmap, flip : Bool) : ByteBuffer {
        throw new jre.lang.JavaException();
    }

    public function texImage2D(...args : Dynamic) : Dynamic {
        if (args.length == 8 && (args[0] == null || Std.isOfType(args[0], GL10)) && (args[1] == null || Std.isOfType(args[1], String)) && Std.isOfType(args[2], Int) && Std.isOfType(args[3], Int) && Std.isOfType(args[4], Bool) && (args[5] == null || Std.isOfType(args[5], OpenGLESImage)) && Std.isOfType(args[6], Int) && Std.isOfType(args[7], Bool)) {
            this.texImage2D_GL10_String_int_int_boolean_OpenGLESImage_int_boolean(args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7]);
            return null;
        }
        if (args.length == 8) {
            this.texImage2D_GL10_String_int_int_boolean_OpenGLBitmap_int_boolean(args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: texImage2D");
    }

    public function texImage2D_GL10_String_int_int_boolean_OpenGLESImage_int_boolean(gl : GL10, glVersion : String, target : Int, level : Int, generateMipMap : Bool, openGLESImage : OpenGLESImage, border : Int, flip : Bool) : Void {
        throw new jre.lang.JavaException();
    }

    public function texImage2D_GL10_String_int_int_boolean_OpenGLBitmap_int_boolean(gl : GL10, glVersion : String, target : Int, level : Int, generateMipMap : Bool, bitmap : OpenGLBitmap, border : Int, flip : Bool) : Void {
        throw new jre.lang.JavaException();
    }

    public function new() {
    }
}

