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

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Matrix;
import android.graphics.Paint;
import javax.microedition.lcdui.Image;
import org.microemu.android.device.AndroidImageInterface;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class AndroidImageUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new AndroidImageUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : AndroidImageUtil;
    private static function get_instance() : AndroidImageUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : AndroidImageUtil
    #else
    private static final instance : AndroidImageUtil = new AndroidImageUtil()
    #end
    ;
    public static function getInstance() : AndroidImageUtil {
        return AndroidImageUtil.instance;
    }

    public function paintBitmap(bitmap : Bitmap, originalBitmap : Bitmap, paint : Paint) : Void {
        bitmap.eraseColor(Color.TRANSPARENT);
        final canvas : Canvas = new Canvas();
        canvas.setBitmap(bitmap);
        canvas.drawBitmap(originalBitmap, 0.0, 0.0, paint);
    }

    public function paint(image : Image, originalImage : Image, paint : Paint) : Void {
        final androidImage : AndroidImageInterface = (cast image : AndroidImageInterface);
        androidImage.getBitmap().eraseColor(Color.TRANSPARENT);
        final canvas : Canvas = androidImage.getCanvas();
        final originalAndroidImage : AndroidImageInterface = (cast originalImage : AndroidImageInterface);
        canvas.drawBitmap(originalAndroidImage.getBitmap(), 0.0, 0.0, paint);
    }

    public function rotate(image : Image, originalImage : Image, matrix : Matrix, paint : Paint) : Void {
        final androidImage : AndroidImageInterface = (cast image : AndroidImageInterface);
        androidImage.getBitmap().eraseColor(Color.TRANSPARENT);
        final canvas : Canvas = androidImage.getCanvas();
        canvas.concat(matrix);
        final originalAndroidImage : AndroidImageInterface = (cast originalImage : AndroidImageInterface);
        canvas.drawBitmap(originalAndroidImage.getBitmap(), 0.0, 0.0, paint);
    }

    public function new() {
    }
}

