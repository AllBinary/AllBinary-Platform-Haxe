// Generated Code Do Not Modify
package org.allbinary.graphics.opengles;

import javax.microedition.khronos.opengles.GL10;
import javax.microedition.lcdui.Image;
import org.allbinary.image.opengles.OpenGLStrings;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.ForcedLogUtil;
import org.allbinary.logic.communication.log.PreLogUtil;

class OpenGLLogUtil {
    private static final instance : OpenGLLogUtil = new OpenGLLogUtil();
    public static function getInstance() : OpenGLLogUtil {
        return OpenGLLogUtil.instance;
    }

    private final MAX_TEXTURE : String = " Max Texture Size: ";
    public function logError(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            this.logError_GL10(args[0]);
            return null;
        }
        if (args.length == 2) {
            this.logError_GL10_Image(args[0], args[1]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: logError");
    }

    public function logError_GL10(gl : GL10) : Void {
        final error : Int = gl.glGetError();
        if (error != javax.microedition.khronos.opengles.GL10.GL10Fields.GL_NO_ERROR) {
            final stringBuffer : StringMaker = new StringMaker();
            stringBuffer.append(OpenGLStrings.getInstance().GL_ERROR_LABEL);
            stringBuffer.appendint(error);
            if (error == 1281) {
                stringBuffer.append(this.MAX_TEXTURE);
                final maxTextureSize : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...1) 0]);
                gl.glGetIntegerv(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_MAX_TEXTURE_SIZE, maxTextureSize, 0);
                stringBuffer.appendint(maxTextureSize[0]);
            }
            if (error == 1280) {
                PreLogUtil.put(Std.string(stringBuffer), this, OpenGLStrings.getInstance().SET);
            } else {
                ForcedLogUtil.log(Std.string(stringBuffer), this);
            }
        }
    }

    private final LOG_ERROR : String = "logError";
    private final IMAGE : String = " Image: ";
    public function logError_GL10_Image(gl : GL10, image : Image) : Void {
        final error : Int = gl.glGetError();
        if (error != javax.microedition.khronos.opengles.GL10.GL10Fields.GL_NO_ERROR) {
            final stringBuffer : StringMaker = new StringMaker();
            stringBuffer.append(OpenGLStrings.getInstance().GL_ERROR_LABEL);
            stringBuffer.appendint(error);
            if (error == 1281) {
                stringBuffer.append(this.MAX_TEXTURE);
                final maxTextureSize : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...1) 0]);
                gl.glGetIntegerv(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_MAX_TEXTURE_SIZE, maxTextureSize, 0);
                stringBuffer.appendint(maxTextureSize[0]);
            }
            stringBuffer.append(this.IMAGE);
            stringBuffer.append(Std.string(image));
            PreLogUtil.put(Std.string(stringBuffer), this, this.LOG_ERROR);
        }
    }

    public function new() {
    }
}

