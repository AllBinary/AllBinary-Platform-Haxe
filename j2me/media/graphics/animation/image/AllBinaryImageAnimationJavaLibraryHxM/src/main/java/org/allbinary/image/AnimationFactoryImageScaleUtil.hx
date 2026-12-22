/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
package org.allbinary.image;

import javax.microedition.lcdui.Image;
import org.allbinary.animation.image.AnimationFactoryInitializationVisitor;
import org.allbinary.animation.image.BaseImageAnimationFactory;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.media.ScaleProperties;
import org.allbinary.media.image.ImageJ2MEScaleUtil;
import org.allbinary.string.CommonLabels;
import org.allbinary.string.CommonStrings;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class AnimationFactoryImageScaleUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new AnimationFactoryImageScaleUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : AnimationFactoryImageScaleUtil;
    private static function get_instance() : AnimationFactoryImageScaleUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : AnimationFactoryImageScaleUtil
    #else
    private static final instance : AnimationFactoryImageScaleUtil = new AnimationFactoryImageScaleUtil()
    #end
    ;
    public static function getInstance() : AnimationFactoryImageScaleUtil {
        return AnimationFactoryImageScaleUtil.instance;
    }

    private final imageScaleUtil : ImageJ2MEScaleUtil = ImageJ2MEScaleUtil.getInstance();
    // throws Exception
    public function createImage(image : Image, width : Int, height : Int, scaleWidth : Int, scaleHeight : Int) : Image {
        var scaledImage : Image = null;
        if (scaleWidth != 0 && scaleHeight != 0) {
            final scaleX : Float = (scaleWidth) / (width);
            final scaleY : Float = (scaleHeight) / (height);
            if ((scaleX == 1.0 && scaleY == 1.0) || (scaleX == 0.0 || scaleY == 0.0)) {
                scaledImage = image;
            } else {
                final scaledWidth : Int = jre.lang.JavaMath.d2i((scaleX * width));
                final scaledHeight : Int = jre.lang.JavaMath.d2i((scaleY * height));
                scaledImage = this.imageScaleUtil.scale(image, scaledWidth, scaledHeight);
            }
        } else {
            scaledImage = image;
        }
        return scaledImage;
    }

    // throws Exception
    public function processAdjust(baseImageAnimationFactory : BaseImageAnimationFactory) : Void {
        final scaleProperties : ScaleProperties = baseImageAnimationFactory.getScalePropertiesP();
        if (scaleProperties.scaleWidth != 0 && scaleProperties.scaleHeight != 0) {
            final animationFactoryInitializationVisitor : AnimationFactoryInitializationVisitor = baseImageAnimationFactory.getAnimationFactoryInitializationVisitorP();
            final scaleX : Float = (jre.lang.JavaNumber.toFloat(scaleProperties.scaleWidth)) / (jre.lang.JavaNumber.toFloat(animationFactoryInitializationVisitor.width));
            final scaleY : Float = (jre.lang.JavaNumber.toFloat(scaleProperties.scaleHeight)) / (jre.lang.JavaNumber.toFloat(animationFactoryInitializationVisitor.height));
            if ((scaleX == 1.0 && scaleY == 1.0) || (scaleX == 0.0 || scaleY == 0.0)) {
            } else {
                animationFactoryInitializationVisitor.dx = jre.lang.JavaNumber.toInt((jre.lang.JavaNumber.toFloat(animationFactoryInitializationVisitor.originalDx) *scaleX));
                animationFactoryInitializationVisitor.dy = jre.lang.JavaNumber.toInt((jre.lang.JavaNumber.toFloat(animationFactoryInitializationVisitor.originalDy) *scaleY));
            }
        } else {
        }
    }

    public function new() {
    }
}

