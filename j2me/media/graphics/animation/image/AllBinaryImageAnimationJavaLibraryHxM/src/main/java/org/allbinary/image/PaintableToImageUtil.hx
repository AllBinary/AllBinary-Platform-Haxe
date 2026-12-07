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
import org.allbinary.graphics.paint.PaintableInterface;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class PaintableToImageUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new PaintableToImageUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : PaintableToImageUtil;
    private static function get_instance() : PaintableToImageUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : PaintableToImageUtil
    #else
    private static final instance : PaintableToImageUtil = new PaintableToImageUtil()
    #end
    ;
    // throws Exception
    public static function getImage(paintableInterface : PaintableInterface, width : Int, height : Int) : Image {
        var image : Image = GameFeatureImageCacheFactory.getInstance().get(std.Type.getClassName(std.Type.getClass(PaintableToImageUtil.instance)), width, height);
        var graphics : Graphics = image.getGraphics();
        paintableInterface.paint(graphics);
        return image;
    }

    public function new() {
    }
}

