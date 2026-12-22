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
import org.allbinary.graphics.Anchor;
import org.allbinary.image.ImageCache;
import org.allbinary.logic.communication.log.PreLogUtil;
import org.microemu.device.playn.PlaynImmutableImage;
import org.microemu.device.playn.PlaynMutableImage;
import playn.core.CanvasImage;
import playn.core.CanvasSurface;
import playn.core.CoreImage;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ImageScaleUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ImageScaleUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ImageScaleUtil;
    private static function get_instance() : ImageScaleUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ImageScaleUtil
    #else
    private static final instance : ImageScaleUtil = new ImageScaleUtil()
    #end
    ;
    public static function getInstance() : ImageScaleUtil {
        return ImageScaleUtil.instance;
    }

    public function new() {
    }

    // throws Exception
    public function createImage2(imageCache : ImageCache, originalImage : Image, scaleNominatorX : Float, scaleDenominatorX : Float, scaleNominatorY : Float, scaleDenominatorY : Float, cached : Bool) : Image {
        return this.createImage3(imageCache, originalImage, scaleNominatorX, scaleDenominatorX, scaleNominatorY, scaleDenominatorY, cached, true);
    }

    // throws Exception
    public function createImage3(imageCache : ImageCache, originalImage : Image, scaleNominatorX : Float, scaleDenominatorX : Float, scaleNominatorY : Float, scaleDenominatorY : Float, cached : Bool, mutable : Bool) : Image {
        var scaleX : Float = scaleNominatorX / scaleDenominatorX;
        var scaleY : Float = scaleNominatorY / scaleDenominatorY;
        return this.createImage(imageCache, originalImage, scaleX, scaleY, cached);
    }

    // throws Exception
    public function createImage(imageCache : ImageCache, originalImage : Image, scaleX : Float, scaleY : Float, cached : Bool) : Image {
        return this.createImageInternal(originalImage, scaleX, scaleY);
    }

    // throws Exception
    public function createImageInternal(originalImage : Image, scaleX : Float, scaleY : Float) : Image {
        final image : Image = ImageCreationUtil.getInstance().getInstanceFor(jre.lang.JavaNumber.toInt((jre.lang.JavaNumber.toFloat(originalImage.getWidth()) *scaleX)), jre.lang.JavaNumber.toInt((jre.lang.JavaNumber.toFloat(originalImage.getHeight()) *scaleY)));
        if (image.isMutable()) {
            var originalPlayNImage : CoreImage = null;
            if (originalImage.isMutable()) {
                final originalHTMLImage : PlaynMutableImage = (cast originalImage : PlaynMutableImage);
                originalPlayNImage = (cast originalHTMLImage.getImage() : CoreImage);
            } else {
                final originalHTMLImage : PlaynImmutableImage = (cast originalImage : PlaynImmutableImage);
                originalPlayNImage = (cast originalHTMLImage.getImage() : CoreImage);
            }
            final htmlImage : PlaynMutableImage = (cast image : PlaynMutableImage);
            final canvasImage : CanvasImage = (cast htmlImage.getImage() : CanvasImage);
            final canvasSurface : CanvasSurface = htmlImage.getCanvasSurface(canvasImage);
            canvasSurface.drawImage(originalPlayNImage, 0, 0, image.getWidth(), image.getHeight(), 0, 0, originalPlayNImage.width(), originalPlayNImage.height());
            return image;
        } else {
            throw new jre.lang.JavaException("Not Mutable");
        }
    }

}

