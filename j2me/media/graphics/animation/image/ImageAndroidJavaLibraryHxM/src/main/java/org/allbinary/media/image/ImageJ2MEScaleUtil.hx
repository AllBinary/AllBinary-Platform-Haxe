/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2023 AllBinary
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
class ImageJ2MEScaleUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ImageJ2MEScaleUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ImageJ2MEScaleUtil;
    private static function get_instance() : ImageJ2MEScaleUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ImageJ2MEScaleUtil
    #else
    private static final instance : ImageJ2MEScaleUtil = new ImageJ2MEScaleUtil()
    #end
    ;
    public static function getInstance() : ImageJ2MEScaleUtil {
        return ImageJ2MEScaleUtil.instance;
    }

    public function new() {
    }

    // throws Exception
    public function scaleArray(images : haxe.ds.Vector<Image>, width : Int, height : Int) : haxe.ds.Vector<Image> {
        for (index in 0...images.length) {
            var image : Image = images[index];
            images[index] = ImageScaleUtil.getInstance().createImage2(GameFeatureImageCacheFactory.getInstance(), image, width / 2.0, jre.lang.JavaNumber.toFloat(image.getWidth()), height, jre.lang.JavaNumber.toFloat(image.getHeight()), false);
        }
        return images;
    }

    // throws Exception
    public function scale(image : Image, width : Int, height : Int) : Image {
        return ImageScaleUtil.getInstance().createImage2(GameFeatureImageCacheFactory.getInstance(), image, width, jre.lang.JavaNumber.toFloat(image.getWidth()), height, jre.lang.JavaNumber.toFloat(image.getHeight()), false);
    }

}

