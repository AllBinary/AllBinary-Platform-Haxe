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
import org.allbinary.game.configuration.feature.Features;
import org.allbinary.game.configuration.feature.GameFeatureFactory;
import org.allbinary.graphics.displayable.DisplayInfoSingleton;
import org.allbinary.graphics.opengles.OpenGLFeatureFactory;
import org.allbinary.graphics.opengles.OpenGLUtil;
import org.allbinary.image.opengles.OpenGLESDeviceImageTranslate;
import org.allbinary.image.opengles.OpenGLESImage;
import org.allbinary.image.opengles.OpenGLESImageExclusionUtil;
import org.allbinary.image.opengles.OpenGLESImageProperties;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.eclipse.swt.graphics.ImageData;
import org.microemu.app.ui.swt.SwtDeviceComponent;
import org.microemu.device.swt.PostLoadSwtImmutableImageProcessor;
import org.microemu.device.swt.PostLoadSwtMutableImageProcessor;
import org.microemu.device.swt.SwtImmutableImage;
import org.microemu.device.swt.SwtMutableImage;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ImageCopyUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ImageCopyUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : ImageCopyUtil;
    private static function get_instance() : ImageCopyUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ImageCopyUtil
    #else
    private static final instance : ImageCopyUtil = new ImageCopyUtil()
    #end
    ;
    public static function getInstance() : ImageCopyUtil {
        return ImageCopyUtil.instance;
    }

    public function new() {
    }

    private final commonStrings : CommonStrings = CommonStrings.getInstance();
    private final gameFeatureFactory : GameFeatureFactory = GameFeatureFactory.getInstance();
    private final features : Features = Features.getInstance();
    private final openGLFeatureFactory : OpenGLFeatureFactory = OpenGLFeatureFactory.getInstance();
    private final openGLUtil : OpenGLUtil = OpenGLUtil.getInstance();
    private final openGLESImageExclusionUtil : OpenGLESImageExclusionUtil = OpenGLESImageExclusionUtil.getInstance();
    private final NO_COPY : String = "SWT should not copy images after initial loading as the alpha is not honored";
    private final UNABLE : String = "Unable to scale image without dimensions";
    // throws Exception
    public function createImageForRotation(originalImage : Image) : Image {
        if (this.features.isFeature(this.openGLFeatureFactory.OPENGL)) {
            var image : Image = originalImage;
            image = SwtOpenGLESImageBridge.addImage(this.openGLUtil, image);
            return image;
        } else {
            return this.createImage(originalImage);
        }
    }

    // throws Exception
    public function createImage(originalImage : Image) : Image {
        if (!this.features.isFeature(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.putF(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR);
            return originalImage;
        }
        var originalImage2 : Image = originalImage;
        if (this.features.isFeature(this.openGLFeatureFactory.OPENGL)) {
            if (jre.lang.JavaNumber.promoted(originalImage.getType() >= OpenGLESImage.TYPE)) {
                final openGLESImage : OpenGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(originalImage);
                originalImage2 = SwtOpenGLESImageBridge.getBitmapImage(openGLESImage);
            }
        }
        var image : Image = null;
        if (originalImage2.isMutable()) {
            final originalMutableImage : SwtMutableImage = (cast originalImage2 : SwtMutableImage);
            image = new SwtMutableImage(SwtDeviceComponent.createImage(originalMutableImage.image.getImageData()));
        } else {
            final originalImmutableImage : SwtImmutableImage = (cast originalImage2 : SwtImmutableImage);
            image = new SwtMutableImage(SwtDeviceComponent.createImage(originalImmutableImage.image.getImageData()));
        }
        image = SwtOpenGLESImageBridge.addImage(this.openGLUtil, image);
        return image;
    }

    // throws Exception
    public function createImageWH(originalImage : Image, width : Int, height : Int, mutable : Bool) : Image {
        var originalImage2 : Image = originalImage;
        if (!this.features.isFeature(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.putF(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR);
            return originalImage;
        }
        if (this.features.isFeature(this.openGLFeatureFactory.OPENGL)) {
            if (SwtOpenGLESImageBridge.isCustomScaling(this.openGLESImageExclusionUtil, originalImage)) {
                return this.createImage2(originalImage, width, height, mutable);
            }
            if (jre.lang.JavaNumber.promoted(originalImage.getType() >= OpenGLESImage.TYPE)) {
                final openGLESImage : OpenGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(originalImage);
                originalImage2 = SwtOpenGLESImageBridge.getBitmapImage(openGLESImage);
            }
        }
        var image : Image = null;
        if (originalImage2.isMutable() && mutable) {
            final originalMutableImage : SwtMutableImage = (cast originalImage2 : SwtMutableImage);
            if (originalMutableImage.getImage() != null) {
                final imageData2 : ImageData = originalMutableImage.image.getImageData();
                final imageData : ImageData = imageData2.scaledTo(width, height);
                image = new SwtMutableImage(SwtDeviceComponent.createImage(imageData));
            } else {
                image = new SwtMutableImage(originalMutableImage.getName(), new PostLoadSwtMutableImageProcessor(originalMutableImage));
            }
        } else {
            final originalImmutableImage : SwtImmutableImage = (cast originalImage2 : SwtImmutableImage);
            if (originalImmutableImage.getImage() != null) {
                final imageData2 : ImageData = originalImmutableImage.image.getImageData();
                if (width > 0 && height > 0) {
                    final imageData : ImageData = imageData2.scaledTo(width, height);
                    image = new SwtImmutableImage(originalImage.getName(), SwtDeviceComponent.createImage(imageData));
                } else {
                    this.logUtil.putF(UNABLE, this, this.commonStrings.CONSTRUCTOR);
                    image = new SwtImmutableImage(originalImmutableImage.getName(), new PostLoadSwtImmutableImageProcessor(originalImmutableImage));
                }
            } else {
                image = new SwtImmutableImage(originalImmutableImage.getName(), new PostLoadSwtImmutableImageProcessor(originalImmutableImage));
            }
        }
        image = SwtOpenGLESImageBridge.addImage(this.openGLUtil, image);
        return image;
    }

    private final INFORMATION : String = "about_";
    private final LEADERBOARD : String = "leaderboard";
    // throws Exception
    public function createImage2(originalImage : Image, width : Int, height : Int, mutable : Bool) : Image {
        var originalImage2 : Image = originalImage;
        if (!this.features.isFeature(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.putF(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR);
            return originalImage;
        }
        var image : Image = null;
        if (this.features.isFeature(this.openGLFeatureFactory.OPENGL)) {
            final displayInfoSingleton : DisplayInfoSingleton = DisplayInfoSingleton.getInstance();
            if (jre.lang.JavaNumber.promoted(originalImage.getType() >= OpenGLESImage.TYPE)) {
                final openGLESImage : OpenGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(originalImage);
                final openGLESImageProperties : OpenGLESImageProperties = openGLESImage.openGLESImageProperties;
                final openGLWidth : Int = openGLESImage.openGLBitmap.getWidth();
                final openGLHeight : Int = openGLESImage.openGLBitmap.getHeight();
                openGLESImageProperties.scaleX2 = ((width) / openGLWidth);
                openGLESImageProperties.scaleX = openGLESImageProperties.scaleX2;
                openGLESImageProperties.scaleY2 = ((height) / openGLHeight);
                openGLESImageProperties.scaleY = openGLESImageProperties.scaleY2;
                openGLESImageProperties.scaleX = jre.lang.JavaNumber.promoted(jre.lang.JavaNumber.toFloat(openGLESImageProperties.scaleX) *0.75);
                openGLESImageProperties.scaleY = jre.lang.JavaNumber.promoted(jre.lang.JavaNumber.toFloat(openGLESImageProperties.scaleY) *0.75);
                if (originalImage.getHeight() % 2 != 0) {
                    jre.lang.JavaField.op(openGLESImageProperties.scaleX2 += 1.0 / openGLWidth);
                    jre.lang.JavaField.op(openGLESImageProperties.scaleY2 += 1.0 / openGLHeight);
                }
                image = SwtOpenGLESImageBridge.asImage(openGLESImage);
            } else {
                image = originalImage;
                final openGLESImage : OpenGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(SwtOpenGLESImageBridge.addImage(this.openGLUtil, image));
                final openGLESImageProperties : OpenGLESImageProperties = openGLESImage.openGLESImageProperties;
                openGLESImageProperties.scaleX2 = jre.lang.JavaNumber.toFloat(((width)/ jre.lang.JavaNumber.toFloat(openGLESImage.getWidth())));
                openGLESImageProperties.scaleX = openGLESImageProperties.scaleX2;
                openGLESImageProperties.scaleY2 = jre.lang.JavaNumber.toFloat(((height)/ jre.lang.JavaNumber.toFloat(openGLESImage.getHeight())));
                openGLESImageProperties.scaleY = openGLESImageProperties.scaleY2;
                if (jre.lang.JavaString.startsWith(image.getName(), this.INFORMATION)) {
                    openGLESImage.openGLESImageTranslate = new OpenGLESDeviceImageTranslate();
                    final openGLESDeviceImageTranslate : OpenGLESDeviceImageTranslate = (cast openGLESImage.openGLESImageTranslate : OpenGLESDeviceImageTranslate);
                    openGLESDeviceImageTranslate.translateX = jre.lang.JavaNumber.assigned(openGLESDeviceImageTranslate.translateX, jre.lang.JavaNumber.divide(jre.lang.JavaNumber.toFloat(displayInfoSingleton.getLastWidth()) /1.4, openGLESImageProperties.scaleX));
                    openGLESDeviceImageTranslate.translateY = jre.lang.JavaNumber.assigned(openGLESDeviceImageTranslate.translateY, jre.lang.JavaNumber.divide(jre.lang.JavaNumber.divide(displayInfoSingleton.getLastHeight(), 4), openGLESImageProperties.scaleY));
                    openGLESImageProperties.scaleX = jre.lang.JavaNumber.promoted(jre.lang.JavaNumber.toFloat(openGLESImageProperties.scaleX) *0.25);
                    openGLESImageProperties.scaleY = jre.lang.JavaNumber.promoted(jre.lang.JavaNumber.toFloat(openGLESImageProperties.scaleY) *0.25);
                } else {
                    openGLESImageProperties.scaleX = jre.lang.JavaNumber.promoted(jre.lang.JavaNumber.toFloat(openGLESImageProperties.scaleX) *0.75);
                    openGLESImageProperties.scaleY = jre.lang.JavaNumber.promoted(jre.lang.JavaNumber.toFloat(openGLESImageProperties.scaleY) *0.75);
                    if (jre.lang.JavaString.startsWith(image.getName(), this.LEADERBOARD)) {
                        openGLESImage.openGLESImageTranslate = new OpenGLESDeviceImageTranslate();
                        final openGLESDeviceImageTranslate : OpenGLESDeviceImageTranslate = (cast openGLESImage.openGLESImageTranslate : OpenGLESDeviceImageTranslate);
                        openGLESDeviceImageTranslate.translateX = jre.lang.JavaNumber.assigned(openGLESDeviceImageTranslate.translateX, jre.lang.JavaNumber.divide(jre.lang.JavaNumber.divide(-displayInfoSingleton.getLastWidth(), 40), openGLESImageProperties.scaleX));
                    }
                    if (jre.lang.JavaString.startsWith(image.getName(), this.LEADERBOARD)) {
                    } else {
                        openGLESImageProperties.scaleX = 1.0;
                        openGLESImageProperties.scaleY = 1.0;
                    }
                }
                image = SwtOpenGLESImageBridge.asImage(openGLESImage);
            }
        } else {
            if (originalImage2.isMutable() && mutable) {
                final originalMutableImage : SwtMutableImage = (cast originalImage2 : SwtMutableImage);
                if (originalMutableImage.getImage() != null) {
                    final imageData2 : ImageData = originalMutableImage.image.getImageData();
                    final imageData : ImageData = imageData2.scaledTo(width, height);
                    image = new SwtMutableImage(SwtDeviceComponent.createImage(imageData));
                } else {
                    image = new SwtMutableImage(originalMutableImage.getName(), new PostLoadSwtMutableImageProcessor(originalMutableImage));
                }
            } else {
                final originalImmutableImage : SwtImmutableImage = (cast originalImage2 : SwtImmutableImage);
                if (originalImmutableImage.getImage() != null) {
                    final imageData2 : ImageData = originalImmutableImage.image.getImageData();
                    final imageData : ImageData = imageData2.scaledTo(width, height);
                    image = new SwtImmutableImage(originalImage.getName(), SwtDeviceComponent.createImage(imageData));
                } else {
                    image = new SwtImmutableImage(originalImmutableImage.getName(), new PostLoadSwtImmutableImageProcessor(originalImmutableImage));
                }
            }
            image = SwtOpenGLESImageBridge.addImage(this.openGLUtil, image);
        }
        return image;
    }

    // throws Exception
    public function createImageScale(originalImage : Image, canvasScale : Float, resize : Bool) : Image {
        if (!this.features.isFeature(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.putF(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR);
            return originalImage;
        }
        var newWidth : Int = jre.lang.JavaNumber.toInt((jre.lang.JavaNumber.promoted(jre.lang.JavaNumber.toFloat(originalImage.getWidth()) *canvasScale)));
        var newHeight : Int = jre.lang.JavaNumber.toInt((jre.lang.JavaNumber.promoted(jre.lang.JavaNumber.toFloat(originalImage.getHeight()) *canvasScale)));
        if (resize) {
            if (newWidth < newHeight) {
                newWidth = newHeight;
            }
            if (newHeight < newWidth) {
                newHeight = newWidth;
            }
        }
        final image : Image = this.createImageWH(originalImage, newWidth, newHeight, true);
        if (image.isMutable()) {
            var originalImageData : ImageData = ((cast originalImage.getImage() : org.eclipse.swt.graphics.Image)).getImageData();
            final mutableImage2 : SwtMutableImage = (cast image : SwtMutableImage);
            final halfWidthDelta : Int = jre.lang.JavaNumber.toInt(jre.lang.JavaNumber.divide((newWidth - originalImage.getWidth()), 2));
            final halfHeightDelta : Int = jre.lang.JavaNumber.toInt(jre.lang.JavaNumber.divide((newHeight - originalImage.getHeight()), 2));
            final originalPixelArray : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...jre.lang.JavaNumber.promoted(originalImage.getWidth() * originalImage.getHeight())) 0]);
            final newPixelArray : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...jre.lang.JavaNumber.promoted(image.getWidth() * image.getHeight())) 0]);
            final width : Int = originalImage.getWidth();
            final height : Int = originalImage.getHeight();
            for (i in 0...height) {
                originalImageData.getPixels_int_int_int_intArray_int(0, i, width, originalPixelArray, (i * width));
            }
            for (index in halfWidthDelta...width) {
                for (index2 in halfHeightDelta...height) {
                    newPixelArray[index + (index2 * width)] = originalPixelArray[(index - halfWidthDelta) + ((index2 - halfHeightDelta) * width)];
                }
            }
            ((cast mutableImage2.getImage() : org.eclipse.swt.graphics.Image)).getImageData().setPixels_int_int_int_intArray_int(0, 0, image.getWidth(), newPixelArray, 0);
            return image;
        } else {
            final originalImmutableImage : SwtImmutableImage = (cast image : SwtImmutableImage);
            var originalImageData : ImageData = ((cast originalImage.getImage() : org.eclipse.swt.graphics.Image)).getImageData();
            final halfWidthDelta : Int = jre.lang.JavaNumber.toInt(jre.lang.JavaNumber.divide((newWidth - originalImage.getWidth()), 2));
            final halfHeightDelta : Int = jre.lang.JavaNumber.toInt(jre.lang.JavaNumber.divide((newHeight - originalImage.getHeight()), 2));
            final originalPixelArray : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...jre.lang.JavaNumber.promoted(originalImage.getWidth() * originalImage.getHeight())) 0]);
            final newPixelArray : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...jre.lang.JavaNumber.promoted(image.getWidth() * image.getHeight())) 0]);
            final width : Int = originalImage.getWidth();
            final height : Int = originalImage.getHeight();
            for (i in 0...height) {
                originalImageData.getPixels_int_int_int_intArray_int(0, i, width, originalPixelArray, (i * width));
            }
            for (index in halfWidthDelta...width) {
                for (index2 in halfHeightDelta...height) {
                    newPixelArray[index + (index2 * width)] = originalPixelArray[(index - halfWidthDelta) + ((index2 - halfHeightDelta) * width)];
                }
            }
            ((cast originalImmutableImage.getImage() : org.eclipse.swt.graphics.Image)).getImageData().setPixels_int_int_int_intArray_int(0, 0, image.getWidth(), newPixelArray, 0);
            return image;
        }
    }

}

