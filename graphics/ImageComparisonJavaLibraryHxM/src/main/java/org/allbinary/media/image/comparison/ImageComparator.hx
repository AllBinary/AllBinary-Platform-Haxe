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
package org.allbinary.media.image.comparison;

//import java.awt.Color;
//import java.awt.image.BufferedImage;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.color.ColorCacheFactory;
import org.allbinary.graphics.color.ColorCacheable;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.util.cache.AutomaticCacheInterface;
import org.allbinary.media.image.comparison.pixel.PixelDeltaFactory;

class ImageComparator {
    private final imageComparatorConstraintsInterface : ImageComparatorConstraintsInterface;
    public function new(imageComparatorConstraintsInterface : ImageComparatorConstraintsInterface) {
        this.imageComparatorConstraintsInterface = imageComparatorConstraintsInterface;
    }

    // throws Exception
    private function process(imageComparisonInfo : ImageComparisonResult, point : GPoint) : Void {
        final isCollsionWithAvoidRectangles : Bool = this.imageComparatorConstraintsInterface.isCollisionWithAvoidRectangles_GPoint(point);
        if (!isCollsionWithAvoidRectangles) {
            final rgb1 : Int = imageComparisonInfo.getBufferedImages()[0].getRGB(point.getX(), point.getY());
            final rgb2 : Int = imageComparisonInfo.getBufferedImages()[1].getRGB(point.getX(), point.getY());
            final automaticCacheInterface : AutomaticCacheInterface = ColorCacheFactory.getInstance();
            final colorInteger : Null<Int> = (rgb1);
            final colorCacheable : ColorCacheable = (cast automaticCacheInterface.get(colorInteger) : ColorCacheable);
            final color : Color = colorCacheable.getColor();
            final colorInteger2 : Null<Int> = (rgb2);
            final colorCacheable2 : ColorCacheable = (cast automaticCacheInterface.get(colorInteger) : ColorCacheable);
            final color2 : Color = colorCacheable.getColor();
            if (this.imageComparatorConstraintsInterface.isColorAllowed(0, point, color) || this.imageComparatorConstraintsInterface.isColorAllowed(1, point, color2)) {
                if (jre.lang.JavaMath.iabs(rgb1 - rgb2) <= imageComparisonInfo.getTolerance()) {
                    jre.lang.JavaField.op(imageComparisonInfo.pixelsThatMatch++);
                } else {
                    imageComparisonInfo.add(PixelDeltaFactory.getInstance(point.getX(), point.getY(), rgb1, rgb2));
                }
            }
        } else {
            jre.lang.JavaField.op(imageComparisonInfo.pixelsIgnored++);
        }
    }

    public function compare(...args : Dynamic) : Dynamic {
        if (args.length == 5) {
            return this.compare_BufferedImage_BufferedImage_Long_Long_int(args[0], args[1], args[2], args[3], args[4]);
        }
        if (args.length == 6) {
            return this.compare_BufferedImage_BufferedImage_Long_Long_int_String(args[0], args[1], args[2], args[3], args[4], args[5]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: compare");
    }

    // throws Exception
    public function compare_BufferedImage_BufferedImage_Long_Long_int(bufferedImage1 : BufferedImage, bufferedImage2 : BufferedImage, frameOne : Null<haxe.Int64>, frameTwo : Null<haxe.Int64>, tolerance : Int) : ImageComparisonResult {
        return this.compare(bufferedImage1, bufferedImage2, frameOne, frameTwo, tolerance, StringUtil.getInstance().EMPTY_STRING);
    }

    // throws Exception
    public function compare_BufferedImage_BufferedImage_Long_Long_int_String(bufferedImage1 : BufferedImage, bufferedImage2 : BufferedImage, frameOne : Null<haxe.Int64>, frameTwo : Null<haxe.Int64>, tolerance : Int, name : String) : ImageComparisonResult {
        if (bufferedImage1 == null || bufferedImage2 == null) {
            throw new jre.lang.JavaException("Input images must not be null.");
        }
        final imageComparisonInfo : ImageComparisonResult = new ImageComparisonResult(name, bufferedImage1, bufferedImage2, frameOne, frameTwo, tolerance);
        for (indexY in 0...imageComparisonInfo.imageHeight) {
            for (indexX in 0...imageComparisonInfo.imageWidth) {
                this.process(imageComparisonInfo, PointFactory.getInstance().createXY(indexX, indexY));
                if (imageComparisonInfo.getNonMatchingPixelVector().size() > this.imageComparatorConstraintsInterface.getMaxNonMatchingPixelDeltas()) {
                    break;
                }
            }
        }
        return imageComparisonInfo;
    }

}

