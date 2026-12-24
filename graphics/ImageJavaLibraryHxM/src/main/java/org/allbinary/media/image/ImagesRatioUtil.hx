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

//import java.awt.Point;
//import java.awt.Graphics2D;
//import java.awt.image.BufferedImage;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonLabels;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ImagesRatioUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ImagesRatioUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : ImagesRatioUtil;
    private static function get_instance() : ImagesRatioUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ImagesRatioUtil
    #else
    private static final instance : ImagesRatioUtil = new ImagesRatioUtil()
    #end
    ;
    public static function getInstance() : ImagesRatioUtil {
        return ImagesRatioUtil.instance;
    }

    public function new() {
    }

    private final imageUtil : ImageUtil = ImageUtil.getInstance();
    public function isEqual(bufferedImageArray : haxe.ds.Vector<BufferedImage>, totalImages : Int) : Bool {
        var end : Int = totalImages;
        if (bufferedImageArray.length < totalImages) {
            end = bufferedImageArray.length;
        }
        final ratio : Float = (jre.lang.JavaNumber.toFloat(bufferedImageArray[0].getWidth())/ jre.lang.JavaNumber.toFloat(bufferedImageArray[0].getHeight()));
        for (index in 1...end) {
            if (ratio != (jre.lang.JavaNumber.toFloat(bufferedImageArray[index].getWidth())/ jre.lang.JavaNumber.toFloat(bufferedImageArray[index].getHeight()))) {
                return false;
            }
        }
        return true;
    }

    public function getAverage(bufferedImageArray : haxe.ds.Vector<BufferedImage>, totalImages : Int) : Float {
        var ratio : Float = 0.0;
        var end : Int = totalImages;
        if (bufferedImageArray.length < totalImages) {
            end = bufferedImageArray.length;
        }
        for (index in 0...end) {
            ratio += (jre.lang.JavaNumber.toFloat(bufferedImageArray[index].getWidth())/ jre.lang.JavaNumber.toFloat(bufferedImageArray[index].getHeight()));
        }
        return (ratio / end);
    }

    public function fudge(...args : Dynamic) : Dynamic {
        if (args.length == 2) {
            return this.fudge_BufferedImage_double(args[0], args[1]);
        }
        if (args.length == 3) {
            return this.fudge_BufferedImageArray_int_double(args[0], args[1], args[2]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: fudge");
    }

    // throws Exception
    public function fudge_BufferedImage_double(bufferedImage : BufferedImage, ratio : Float) : BufferedImage {
        var imageRatio : Float = (jre.lang.JavaNumber.toFloat(bufferedImage.getWidth())/ jre.lang.JavaNumber.toFloat(bufferedImage.getHeight()));
        var point : Point = new Point();
        var newHeight : Int = bufferedImage.getHeight();
        var newWidth : Int = bufferedImage.getWidth();
        if (ratio > imageRatio) {
            newWidth = jre.lang.JavaMath.d2i((jre.lang.JavaNumber.toFloat(bufferedImage.getHeight()) * ratio));
            point.x = jre.lang.JavaNumber.divide((newWidth - bufferedImage.getWidth()), 2);
        } else {
            newHeight = jre.lang.JavaMath.d2i((jre.lang.JavaNumber.toFloat(bufferedImage.getWidth()) / ratio));
            point.y = jre.lang.JavaNumber.divide((newHeight - bufferedImage.getHeight()), 2);
        }
        final commonLabels : CommonLabels = CommonLabels.getInstance();
        this.logUtil.putF(commonLabels.WIDTH_LABEL + bufferedImage.getWidth() + " newWidth: " + newWidth + jre.lang.JavaField.text(commonLabels.HEIGHT_LABEL) + bufferedImage.getHeight() + " newHeight: " + newHeight + " needed ratio: " + jre.lang.JavaString.dstr((newWidth / newHeight)), this, "fudge");
        var newBufferedImage : BufferedImage = this.imageUtil.create(newWidth, newHeight);
        var g : Graphics2D = newBufferedImage.createGraphics();
        if (point.x > 0) {
            var firstColumnBufferedImage : BufferedImage = bufferedImage.getSubimage(0, 0, 1, bufferedImage.getHeight());
            var lastColumnBufferedImage : BufferedImage = bufferedImage.getSubimage(bufferedImage.getWidth() - 1, 0, 1, bufferedImage.getHeight());
            this.logUtil.putF("Draw some columns to fill in gap", this, "fudge");
            for (index in 0...point.x) {
                g.drawImage(firstColumnBufferedImage, index, 0, null);
                g.drawImage(lastColumnBufferedImage, newWidth - index, 0, null);
            }
        }
        if (point.y > 0) {
            var firstRowBufferedImage : BufferedImage = bufferedImage.getSubimage(0, 0, bufferedImage.getWidth(), 1);
            var lastRowBufferedImage : BufferedImage = bufferedImage.getSubimage(0, bufferedImage.getHeight() - 1, bufferedImage.getWidth(), 1);
            this.logUtil.putF("Draw some rows to fill in gap", this, "fudge");
            for (index in 0...point.y) {
                g.drawImage(firstRowBufferedImage, 0, index, null);
                g.drawImage(lastRowBufferedImage, 0, newHeight - index, null);
            }
        }
        g.drawImage(bufferedImage, point.x, point.y, bufferedImage.getWidth(), bufferedImage.getHeight(), null);
        return newBufferedImage;
    }

    // throws Exception
    public function fudge_BufferedImageArray_int_double(bufferedImageArray : haxe.ds.Vector<BufferedImage>, totalImages : Int, ratio : Float) : haxe.ds.Vector<BufferedImage> {
        var end : Int = totalImages;
        if (bufferedImageArray.length < totalImages) {
            end = bufferedImageArray.length;
        }
        final fudgedBufferedImageArray : haxe.ds.Vector<BufferedImage> = haxe.ds.Vector.fromArrayCopy([for (index in 0...end) null]);
        for (index in 0...end) {
            fudgedBufferedImageArray[index] = fudge(bufferedImageArray[index], ratio);
        }
        return fudgedBufferedImageArray;
    }

}

