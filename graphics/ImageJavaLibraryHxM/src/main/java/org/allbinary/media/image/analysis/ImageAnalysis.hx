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
package org.allbinary.media.image.analysis;

//import java.awt.Color;
//import java.awt.image.BufferedImage;
import org.allbinary.graphics.color.ColorCacheFactory;
import org.allbinary.graphics.color.ColorCacheable;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonLabels;
import org.allbinary.string.CommonStrings;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ImageAnalysis {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ImageAnalysis();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ImageAnalysis;
    private static function get_instance() : ImageAnalysis { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ImageAnalysis
    #else
    private static final instance : ImageAnalysis = new ImageAnalysis()
    #end
    ;
    public static function getInstance() : ImageAnalysis {
        return ImageAnalysis.instance;
    }

    public final logUtil : LogUtil = LogUtil.getInstance();
    public function new() {
    }

    // throws Exception
    public function process(bufferedImageArray : haxe.ds.Vector<BufferedImage>, colorRangeInterface : ColorRangeInterface) : haxe.ds.Vector<ImageAnalysisResults> {
        final commonStrings : CommonStrings = CommonStrings.getInstance();
        this.logUtil.putF(jre.lang.JavaField.text(CommonLabels.getInstance().START) + Std.string(colorRangeInterface), this, commonStrings.PROCESS);
        var imageAnalysisResultsArray : haxe.ds.Vector<ImageAnalysisResults> = haxe.ds.Vector.fromArrayCopy([for (index in 0...bufferedImageArray.length) null]);
        for (index in 0...bufferedImageArray.length) {
            imageAnalysisResultsArray[index] = ImageAnalysis.processStatic(bufferedImageArray[index], colorRangeInterface);
        }
        return imageAnalysisResultsArray;
    }

    // throws Exception
    public static function processStatic(bufferedImage : BufferedImage, colorRangeInterface : ColorRangeInterface) : ImageAnalysisResults {
        var imageAnalysisResults : ImageAnalysisResults = new ImageAnalysisResults();
        var redTotal : haxe.Int64 = 0;
        var greenTotal : haxe.Int64 = 0;
        var blueTotal : haxe.Int64 = 0;
        for (indexY in 0...bufferedImage.getHeight()) {
            for (indexX in 0...bufferedImage.getWidth()) {
                var keyInteger : Null<Int> = jre.lang.Integer.valueOf(bufferedImage.getRGB(indexX, indexY));
                var colorCacheable : ColorCacheable = (cast ColorCacheFactory.getInstance().get(keyInteger) : ColorCacheable);
                var color : Color = colorCacheable.getColor();
                ImageAnalysis.processColorRangeResults(imageAnalysisResults, colorRangeInterface, color);
                ImageAnalysis.processImageColorResults(imageAnalysisResults.getImageColorResults(), colorRangeInterface, color);
                redTotal += color.getRed();
                greenTotal += color.getGreen();
                blueTotal += color.getBlue();
            }
        }
        var totalPixels : haxe.Int64 = imageAnalysisResults.getImageColorRangeResults().getTotalPixelsChecked();
        final colorAverage : ColorAverage = imageAnalysisResults.getImageColorResults().getColorAverage();
        colorAverage.setAvgRed(jre.lang.JavaNumber.toFloat(redTotal)/ jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.toFloat(totalPixels)));
        colorAverage.setAvgGreen(jre.lang.JavaNumber.toFloat(greenTotal)/ jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.toFloat(totalPixels)));
        colorAverage.setAvgBlue(jre.lang.JavaNumber.toFloat(blueTotal)/ jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.toFloat(totalPixels)));
        return imageAnalysisResults;
    }

    private static function processColorRangeResults(imageAnalysisResults : ImageAnalysisResults, colorRangeInterface : ColorRangeInterface, color : Color) : Void {
        if (colorRangeInterface.isInRange(color)) {
            imageAnalysisResults.getImageColorRangeResults().addMatchingPixelsChecked();
        } else {
        }
        imageAnalysisResults.getImageColorRangeResults().addTotalPixelsChecked();
    }

    private static function processImageColorResults(imageColorResults : ImageColorResults, colorRangeInterface : ColorRangeInterface, color : Color) : Void {
        if (color.getRed() < imageColorResults.getColorRange().getMinRed()) {
            imageColorResults.getColorRange().setMinRed(color.getRed());
        }
        if (color.getGreen() < imageColorResults.getColorRange().getMinGreen()) {
            imageColorResults.getColorRange().setMinGreen(color.getGreen());
        }
        if (color.getBlue() < imageColorResults.getColorRange().getMinBlue()) {
            imageColorResults.getColorRange().setMinBlue(color.getBlue());
        }
        if (color.getRed() > imageColorResults.getColorRange().getMaxRed()) {
            imageColorResults.getColorRange().setMaxRed(color.getRed());
        }
        if (color.getGreen() > imageColorResults.getColorRange().getMaxGreen()) {
            imageColorResults.getColorRange().setMaxGreen(color.getGreen());
        }
        if (color.getBlue() > imageColorResults.getColorRange().getMaxBlue()) {
            imageColorResults.getColorRange().setMaxBlue(color.getBlue());
        }
    }

}

