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
import org.allbinary.graphics.opengles.OpenGLFeatureFactory;
import org.allbinary.image.opengles.OpenGLESImage;
import org.allbinary.logic.communication.log.PreLogUtil;
import org.eclipse.swt.graphics.GC;
import org.microemu.device.swt.SwtImmutableImage;
import org.microemu.device.swt.SwtMutableImage;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ImageRotationUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ImageRotationUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ImageRotationUtil;
    private static function get_instance() : ImageRotationUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ImageRotationUtil
    #else
    private static final instance : ImageRotationUtil = new ImageRotationUtil()
    #end
    ;
    public static function getInstance() : ImageRotationUtil {
        return ImageRotationUtil.instance;
    }

    private final imageSwtRotationUtil : ImageSwtRotationUtil = ImageSwtRotationUtil.getInstance();
    public function new() {
    }

    private final features : Features = Features.getInstance();
    public function rotateImage(originalImage : Image, image : Image, totalAngle : Int) : Void {
        var originalImage2 : Image = originalImage;
        if (this.features.isFeature(OpenGLFeatureFactory.getInstance().OPENGL)) {
            if (image.getType() >= OpenGLESImage.TYPE) {
                final openGLESImage : OpenGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(image);
                openGLESImage.openGLESImageProperties.angle = totalAngle;
                return;
            } else {
                PreLogUtil.put("OpenGL but image is: " + image + " type: " + image.getType(), this, "rotateImage");
            }
        }
        final originalSwtImage : org.eclipse.swt.graphics.Image = ((cast originalImage2.getImage() : org.eclipse.swt.graphics.Image));
        var gc : GC = null;
        var copySwtImage : org.eclipse.swt.graphics.Image = null;
        if (image.isMutable()) {
            final swtImage : SwtMutableImage = (cast image : SwtMutableImage);
            copySwtImage = (cast swtImage.getImage() : org.eclipse.swt.graphics.Image);
            gc = swtImage.getGc();
            this.imageSwtRotationUtil.rotateImage(originalSwtImage, copySwtImage, gc, totalAngle);
        } else {
            PreLogUtil.put("No rotation for: " + Std.string(image), this, "rotateImage");
        }
    }

    // throws Exception
    public function createRotatedImage(originalImage : Image, rotationInDegrees : Int) : Image {
        return originalImage;
    }

}

