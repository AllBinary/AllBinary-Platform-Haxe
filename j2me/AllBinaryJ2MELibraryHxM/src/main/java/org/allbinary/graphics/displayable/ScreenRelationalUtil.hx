// Generated Code Do Not Modify
package org.allbinary.graphics.displayable;

import javax.microedition.lcdui.Image;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ScreenRelationalUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ScreenRelationalUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ScreenRelationalUtil;
    private static function get_instance() : ScreenRelationalUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ScreenRelationalUtil
    #else
    private static final instance : ScreenRelationalUtil = new ScreenRelationalUtil()
    #end
    ;
    public static function getInstance() : ScreenRelationalUtil {
        return ScreenRelationalUtil.instance;
    }

    public function getScaleImage(image : Image) : Float {
        return this.getScaleWH(image.getWidth(), image.getHeight());
    }

    public function getScaleWH(aWidth : Int, aHeight : Int) : Float {
        return this.getScaleWHA(aWidth, aHeight, 20);
    }

    public function getScaleWHA(aWidth : Int, aHeight : Int, add : Int) : Float {
        final displayInfoSingleton : DisplayInfoSingleton = DisplayInfoSingleton.getInstance();
        final last : haxe.ds.Vector<Int> = displayInfoSingleton.getLast();
        final width : Float = last[displayInfoSingleton.WIDTH];
        final height : Float = last[displayInfoSingleton.HEIGHT];
        var largestSize : Float = width;
        if (largestSize < height) {
            largestSize = height;
        }
        var scale : Float = (largestSize) / aWidth;
        return scale;
    }

    public function getScaledHeight(aWidth : Int, aHeight : Int) : Int {
        return jre.lang.JavaMath.d2i((this.getScaleWH(aWidth, aHeight) * aHeight));
    }

    public function getScaledHeightAdd(aWidth : Int, aHeight : Int, add : Int) : Int {
        return jre.lang.JavaMath.d2i((this.getScaleWHA(aWidth, aHeight, add) * aHeight));
    }

    public function new() {
    }
}

