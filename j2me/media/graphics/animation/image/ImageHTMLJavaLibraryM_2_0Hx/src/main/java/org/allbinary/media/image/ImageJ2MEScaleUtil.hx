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
import org.allbinary.logic.communication.log.LogUtil;
import org.microemu.device.playn.PlaynImmutableImage;
import org.microemu.device.playn.PlaynMutableImage;
import playn.core.CoreCanvas;
import playn.core.CoreImage;
import playn.core.ImageImpl;
import playn.core.PlayN;
import playn.html.HtmlGraphics;
import playn.html.HtmlImage;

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

    public final logUtil : LogUtil = LogUtil.getInstance();
    public function new() {
    }

    // throws Exception
    public function scaleArray(images : haxe.ds.Vector<Image>, width : Int, height : Int) : haxe.ds.Vector<Image> {
        var scaledImages : haxe.ds.Vector<Image> = haxe.ds.Vector.fromArrayCopy([for (index in 0...images.length) null]);
        {
            var index : Int = images.length;
            while (--index >= 0) {
            scaledImages[index] = this.scale(images[index], width, height);
            }
        }
        return scaledImages;
    }

    // throws Exception
    public function scale(image : Image, width : Int, height : Int) : Image {
        var originalPlayNImage : CoreImage = null;
        if (image.isMutable()) {
            final originalHTMLImage : PlaynMutableImage = (cast image : PlaynMutableImage);
            originalPlayNImage = (cast originalHTMLImage.getImage() : CoreImage);
        } else {
            final originalHTMLImage : PlaynImmutableImage = (cast image : PlaynImmutableImage);
            originalPlayNImage = (cast originalHTMLImage.getImage() : CoreImage);
        }
        final scaledImage : Image = Image.createImageWH(width, height);
        final htmlImage : PlaynMutableImage = (cast scaledImage : PlaynMutableImage);
        final scaledPlayNImage : ImageImpl = (cast htmlImage.getImage() : ImageImpl);
        final canvas : CoreCanvas = ((cast PlayN.getInstance().graphics() : HtmlGraphics)).get((cast scaledPlayNImage : HtmlImage));
        canvas.drawScale(originalPlayNImage, 0, 0, scaledImage.getWidth(), scaledImage.getHeight(), 0, 0, image.getWidth(), image.getHeight());
        return scaledImage;
    }

}

