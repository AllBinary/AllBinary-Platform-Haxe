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

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ImageToRotationImageArrayUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ImageToRotationImageArrayUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ImageToRotationImageArrayUtil;
    private static function get_instance() : ImageToRotationImageArrayUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ImageToRotationImageArrayUtil
    #else
    private static final instance : ImageToRotationImageArrayUtil = new ImageToRotationImageArrayUtil()
    #end
    ;
    public static function getInstance() : ImageToRotationImageArrayUtil {
        return ImageToRotationImageArrayUtil.instance;
    }

    public function new() {
    }

    // throws Exception
    public function generate(image : Image, angleIncrement : Int, totalAngle : Int) : haxe.ds.Vector<Image> {
        final imageRotationUtil : ImageRotationUtil = ImageRotationUtil.getInstance();
        final totalFrames : Int = jre.lang.JavaMath.idiv(totalAngle, angleIncrement);
        final imageArray : haxe.ds.Vector<Image> = haxe.ds.Vector.fromArrayCopy([for (index in 0...totalFrames) null]);
        imageArray[0] = image;
        for (index in 1...totalFrames) {
            imageArray[index] = imageRotationUtil.createRotatedImage(image, index * angleIncrement);
        }
        return imageArray;
    }

}

