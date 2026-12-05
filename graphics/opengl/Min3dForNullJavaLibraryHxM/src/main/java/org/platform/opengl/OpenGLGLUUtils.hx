// Generated Code Do Not Modify
package org.platform.opengl;

import jre.nio.ByteBuffer;
import javax.microedition.khronos.opengles.GL10;
import org.allbinary.graphics.OpenGLBitmap;
import org.allbinary.image.opengles.OpenGLESImage;

class OpenGLGLUUtils {
    private static final instance : OpenGLGLUUtils = new OpenGLGLUUtils();
    public static function getInstance() : OpenGLGLUUtils {
        return OpenGLGLUUtils.instance;
    }

    public function makeByteBuffer(bmp : OpenGLBitmap, flip : Bool) : ByteBuffer {
        throw new jre.lang.JavaException();
    }

    public function texImage2D(...args : Dynamic) : Dynamic {
        if (args.length == 8 && Std.isOfType(args[0], GL10) && Std.isOfType(args[0], String) && Std.isOfType(args[0], Int) && Std.isOfType(args[0], Int) && Std.isOfType(args[0], Bool) && Std.isOfType(args[0], OpenGLESImage) && Std.isOfType(args[0], Int) && Std.isOfType(args[0], Bool)) {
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

