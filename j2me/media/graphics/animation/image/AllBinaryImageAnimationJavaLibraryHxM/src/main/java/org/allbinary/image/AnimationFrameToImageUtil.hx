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
package org.allbinary.image;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.allbinary.animation.Animation;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class AnimationFrameToImageUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new AnimationFrameToImageUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : AnimationFrameToImageUtil;
    private static function get_instance() : AnimationFrameToImageUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : AnimationFrameToImageUtil
    #else
    private static final instance : AnimationFrameToImageUtil = new AnimationFrameToImageUtil()
    #end
    ;
    public static function getInstance() : AnimationFrameToImageUtil {
        return AnimationFrameToImageUtil.instance;
    }

    // throws Exception
    public function getInstanceTranslate(width : Int, height : Int, animationInterface : Animation) : Image {
        var image : Image = GameFeatureImageCacheFactory.getInstance().get(std.Type.getClassName(std.Type.getClass(AnimationFrameToImageUtil.instance)), ((width * 3) >> 1), ((height * 3) >> 1));
        var graphics : Graphics = image.getGraphics();
        var tranlateX : Int = (width >> 2);
        var tranlateY : Int = (height >> 2);
        graphics.translate(tranlateX, tranlateY);
        animationInterface.paintXY(graphics, 0, 0);
        graphics.translate(-tranlateX, -tranlateY);
        return image;
    }

    // throws Exception
    public function getInstanceWH(width : Int, height : Int, animationInterface : Animation) : Image {
        var image : Image = GameFeatureImageCacheFactory.getInstance().get(std.Type.getClassName(std.Type.getClass(AnimationFrameToImageUtil.instance)), width, height);
        var graphics : Graphics = image.getGraphics();
        animationInterface.paintXY(graphics, 0, 0);
        return image;
    }

    public function new() {
    }
}

