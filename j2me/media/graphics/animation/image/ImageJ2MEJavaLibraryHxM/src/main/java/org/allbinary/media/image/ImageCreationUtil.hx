/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
package org.allbinary.media.image;

import javax.microedition.lcdui.Image;
import org.allbinary.image.GameFeatureImageCacheFactory;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ImageCreationUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ImageCreationUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ImageCreationUtil;
    private static function get_instance() : ImageCreationUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ImageCreationUtil
    #else
    private static final instance : ImageCreationUtil = new ImageCreationUtil()
    #end
    ;
    public static function getInstance() : ImageCreationUtil {
        return ImageCreationUtil.instance;
    }

    public function new() {
    }

    // throws Exception
    public function createImageWH(width : Int, height : Int) : Image {
        final image : Image = GameFeatureImageCacheFactory.getInstance().get(std.Type.getClassName(std.Type.getClass(this)), width, height);
        return image;
    }

    // throws Exception
    public function createImage(width : Int, height : Int, maxScaleX : Float, maxScaleY : Float) : Image {
        final image : Image = GameFeatureImageCacheFactory.getInstance().get(std.Type.getClassName(std.Type.getClass(this)), jre.lang.JavaMath.d2i((width * maxScaleX)) + 1, jre.lang.JavaMath.d2i((height * maxScaleY)) + 1);
        return image;
    }

}

