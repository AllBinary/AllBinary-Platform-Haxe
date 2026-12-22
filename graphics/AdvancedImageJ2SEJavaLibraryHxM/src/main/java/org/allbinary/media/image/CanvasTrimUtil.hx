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
package org.allbinary.media.image;

//import java.awt.image.BufferedImage;
import jre.io.IOException;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class CanvasTrimUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new CanvasTrimUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : CanvasTrimUtil;
    private static function get_instance() : CanvasTrimUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : CanvasTrimUtil
    #else
    private static final instance : CanvasTrimUtil = new CanvasTrimUtil()
    #end
    ;
    public static function getInstance() : CanvasTrimUtil {
        return CanvasTrimUtil.instance;
    }

    private final stringUtil : StringUtil = StringUtil.getInstance();
    // throws IOException
    public function process(imageProcessorInput : ImageProcessorInput, cutCanvasFromLeftReduction : Int, cutCanvasFromTopReduction : Int, cutCanvasFromRightReduction : Int, cutCanvasFromBottomReduction : Int, visitor : ImageProcessedVisitor) : Void {
        final bufferedImageArray : haxe.ds.Vector<BufferedImage> = imageProcessorInput.getBufferedImageArray();
        final subBufferedImageArray : haxe.ds.Vector<BufferedImage> = haxe.ds.Vector.fromArrayCopy([for (index in 0...bufferedImageArray.length) null]);
        final size : Int = bufferedImageArray.length;
        var bufferedImage : BufferedImage = null;
        for (index in 0...size) {
            bufferedImage = bufferedImageArray[index];
            subBufferedImageArray[index] = bufferedImage.getSubimage(cutCanvasFromLeftReduction, cutCanvasFromTopReduction, bufferedImage.getWidth() - cutCanvasFromLeftReduction - cutCanvasFromRightReduction, bufferedImage.getHeight() - cutCanvasFromTopReduction - cutCanvasFromBottomReduction);
            visitor.visit(subBufferedImageArray[index], this.stringUtil.EMPTY_STRING, index);
        }
    }

    public function new() {
    }
}

