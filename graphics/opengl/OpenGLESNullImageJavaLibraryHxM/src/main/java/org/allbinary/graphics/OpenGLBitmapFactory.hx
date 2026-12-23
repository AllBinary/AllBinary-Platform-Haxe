// Generated Code Do Not Modify
package org.allbinary.graphics;

import jre.io.IOException;
import jre.io.InputStream;
import javax.microedition.lcdui.Image;
import org.allbinary.logic.NullUtil;
import org.allbinary.platform.graphics.PlatformBitmapBase;
import org.allbinary.platform.graphics.PlatformBitmapBaseFactory;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class OpenGLBitmapFactory extends PlatformBitmapBaseFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new OpenGLBitmapFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : OpenGLBitmapFactory;
    private static function get_instance() : OpenGLBitmapFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : OpenGLBitmapFactory
    #else
    private static final instance : OpenGLBitmapFactory = new OpenGLBitmapFactory()
    #end
    ;
    public static function getInstance() : OpenGLBitmapFactory {
        return OpenGLBitmapFactory.instance;
    }

    public final ARGB_8888 : OpenGLBitmapConfig;
    public override function createBitmap(...args : Dynamic) : Dynamic {
        if (args.length == 3 && Std.isOfType(args[0], Int) && Std.isOfType(args[1], Int) && (args[2] == null || Std.isOfType(args[2], OpenGLBitmapConfig))) {
            return this.createBitmap_int_int_OpenGLBitmapConfig(args[0], args[1], args[2]);
        }
        if (args.length == 1 && (args[0] == null || Std.isOfType(args[0], Image))) {
            return this.createBitmap_Image(args[0]);
        }
        return super.createBitmap(...args);
    }

    public function createBitmap_int_int_OpenGLBitmapConfig(width : Int, height : Int, config : OpenGLBitmapConfig) : OpenGLBitmap {
        return new OpenGLBitmap(NullUtil.getInstance().NULL_OBJECT);
    }

    // throws IOException
    public function decodeStream(inputStream : InputStream) : OpenGLBitmap {
        return new OpenGLBitmap(NullUtil.getInstance().NULL_OBJECT);
    }

    public override function createBitmap_Image(image : Image) : PlatformBitmapBase {
        return new OpenGLBitmap(NullUtil.getInstance().NULL_OBJECT);
    }

    public function new() {
        super();
        this.ARGB_8888 = new OpenGLBitmapConfig(NullUtil.getInstance().NULL_OBJECT);
    }
}

