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

import org.eclipse.swt.SWT;
import org.eclipse.swt.widgets.Canvas;
import org.eclipse.swt.widgets.Composite;
import org.eclipse.swt.graphics.GC;
import org.eclipse.swt.graphics.ImageData;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonSeps;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.string.CommonLabels;
import org.eclipse.swt.events.PaintEvent;
import org.eclipse.swt.events.PaintListener;
import org.eclipse.swt.graphics.Transform;
import org.eclipse.swt.widgets.Display;
import org.microemu.app.BareMain;
import org.eclipse.swt.graphics.Image;

#if cpp
@:cppFileCode('#include <mutex>')
#end
@:allow(org.allbinary.media.image) class ImageUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ImageUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : ImageUtil;
    private static function get_instance() : ImageUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ImageUtil
    #else
    private static final instance : ImageUtil = new ImageUtil()
    #end
    ;
    public static function getInstance() : ImageUtil {
        return ImageUtil.instance;
    }

    private final commonStrings : CommonStrings = CommonStrings.getInstance();
    private final commonSeps : CommonSeps = CommonSeps.getInstance();
    private var IIOIMAGE_POOL_NAME : String = "IIOIMAGE_POOL_NAME";
    private final CREATE_BUFFERED_IMAGE : String = "createBufferedImage";
    public function new() {
        try {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }

    public function create(width : Int, height : Int) : Image {
        final display : Display = BareMain.shell.getDisplay();
        return new Image(display, width, height);
    }

    // throws Exception
    public function createBufferedImage(bufferedImageArray : haxe.ds.Vector<Image>, percent : Int, scale : Bool) : haxe.ds.Vector<Image> {
        final size : Int = bufferedImageArray.length;
        final scaledBufferedImageArray : haxe.ds.Vector<Image> = haxe.ds.Vector.fromArrayCopy([for (index in 0...size) null]);
        var bufferedImage : Image = null;
        var imageData : ImageData = null;
        for (index in 0...size) {
            bufferedImage = bufferedImageArray[index];
            imageData = bufferedImage.getImageData();
            final newWidth : Int = jre.lang.JavaNumber.toInt((jre.lang.JavaNumber.divide(imageData.width * percent, 100)));
            final newHeight : Int = jre.lang.JavaNumber.toInt((jre.lang.JavaNumber.divide(imageData.height * percent, 100)));
            scaledBufferedImageArray[index] = this.createBufferedImage5(bufferedImage, newWidth, newHeight, scale);
        }
        return scaledBufferedImageArray;
    }

    // throws Exception
    public function createBufferedImage2(bufferedImageArray : haxe.ds.Vector<Image>, percent : Float, scale : Bool) : haxe.ds.Vector<Image> {
        final size : Int = bufferedImageArray.length;
        final scaledBufferedImageArray : haxe.ds.Vector<Image> = haxe.ds.Vector.fromArrayCopy([for (index in 0...size) null]);
        var bufferedImage : Image = null;
        var imageData : ImageData = null;
        for (index in 0...size) {
            bufferedImage = bufferedImageArray[index];
            imageData = bufferedImage.getImageData();
            final newWidth : Int = jre.lang.JavaNumber.toInt((jre.lang.JavaNumber.toFloat(imageData.width) *percent));
            final newHeight : Int = jre.lang.JavaNumber.toInt((jre.lang.JavaNumber.toFloat(imageData.height) *percent));
            scaledBufferedImageArray[index] = this.createBufferedImage5(bufferedImage, newWidth, newHeight, scale);
        }
        return scaledBufferedImageArray;
    }

    // throws Exception
    public function createBufferedImage3(bufferedImageArray : haxe.ds.Vector<Image>, width : Int, height : Int, scale : Bool) : haxe.ds.Vector<Image> {
        final size : Int = bufferedImageArray.length;
        final scaledBufferedImageArray : haxe.ds.Vector<Image> = haxe.ds.Vector.fromArrayCopy([for (index in 0...size) null]);
        for (index in 0...size) {
            scaledBufferedImageArray[index] = this.createBufferedImage5(bufferedImageArray[index], width, height, scale);
        }
        return scaledBufferedImageArray;
    }

    // throws Exception
    public function createBufferedImage4(bufferedImage : Image, newWidth : Int, newHeight : Int) : Image {
        return this.createBufferedImage5(bufferedImage, newWidth, newHeight, true);
    }

    // throws Exception
    public function createBufferedImage5(bufferedImage : Image, newWidth : Int, newHeight : Int, scale : Bool) : Image {
        return this.createBufferedImage6(bufferedImage, newWidth, newHeight, scale, false);
    }

    // throws Exception
    public function createBufferedImage6(bufferedImage : Image, newWidth : Int, newHeight : Int, scale : Bool, allowTranslate : Bool) : Image {
        final imageData : ImageData = bufferedImage.getImageData();
        final width : Float = imageData.width;
        final height : Float = imageData.height;
        final d_newWidth : Float = newWidth;
        final d_newHeight : Float = newHeight;
        final widthRatio : Float = d_newWidth / width;
        final heightRatio : Float = d_newHeight / height;
        var ratioX : Float = 1.0;
        var ratioY : Float = 1.0;
        if (scale) {
            ratioX = widthRatio;
            ratioY = heightRatio;
        }
        this.logUtil.putF(Std.string(new StringMaker().appendfloat(width).append(this.commonSeps.FORWARD_SLASH).appendfloat(height).append(this.commonSeps.COLON).appendint(newWidth).append(this.commonSeps.FORWARD_SLASH).appendint(newHeight).append(this.commonSeps.COLON).appendfloat(widthRatio).append(this.commonSeps.FORWARD_SLASH).appendfloat(heightRatio)), this, this.CREATE_BUFFERED_IMAGE);
        var dx : Float = 0.0;
        var dy : Float = 0.0;
        if (!scale && allowTranslate) {
            dx = (newWidth - width) / 2.0;
            dy = (newHeight - height) / 2.0;
            this.logUtil.putF(Std.string(new StringMaker().append("Translate dx: ").appendfloat(dx).append(" dy: ").appendfloat(dy)), this, this.CREATE_BUFFERED_IMAGE);
        }
        final newBufferedImage : Image = new Image(BareMain.shell.getDisplay(), newWidth, newHeight);
        final gc : GC = new GC(newBufferedImage);
        final affineTransform : Transform = new Transform(gc.getDevice());
        affineTransform.scale(ratioX, ratioY);
        affineTransform.translate(dx, dy);
        gc.setTransform(affineTransform);
        gc.setAntialias(SWT.ON);
        gc.setInterpolation(SWT.HIGH);
        gc.drawImage(bufferedImage, 0, 0, bufferedImage.getBounds().width, bufferedImage.getBounds().height, 0, 0, newWidth, newHeight);
        gc.dispose();
        return newBufferedImage;
    }

    public function drawTransformedImage(image : Image, parent : Composite, dx : Int, dy : Int, width : Int, height : Int) : Canvas {
        final imageCanvas : Canvas = new Canvas(parent, SWT.NONE);
        imageCanvas.addPaintListener(new ImageUtil_Anon_drawTransformedImage_1(dx, dy, image, width, height));
        return imageCanvas;
    }

    public function toString(bufferedImage : Image) : String {
        final commonLabels : CommonLabels = CommonLabels.getInstance();
        final stringBuffer : StringMaker = new StringMaker();
        final imageData : ImageData = bufferedImage.getImageData();
        stringBuffer.append(" org.eclipse.swt.graphics.Image: ");
        stringBuffer.append(commonLabels.WIDTH_LABEL);
        stringBuffer.appendint(jre.lang.JavaNumber.toInt(imageData.width));
        stringBuffer.append(commonLabels.HEIGHT_LABEL);
        stringBuffer.appendint(jre.lang.JavaNumber.toInt(imageData.height));
        stringBuffer.append(" Type: ");
        stringBuffer.appendint(jre.lang.JavaNumber.toInt(imageData.type));
        return Std.string(stringBuffer);
    }

}

