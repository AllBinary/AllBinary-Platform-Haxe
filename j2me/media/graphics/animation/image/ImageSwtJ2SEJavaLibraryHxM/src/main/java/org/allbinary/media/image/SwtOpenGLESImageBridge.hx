// Generated Code Do Not Modify
package org.allbinary.media.image;

import javax.microedition.lcdui.Image;
import org.allbinary.graphics.opengles.OpenGLUtil;
import org.allbinary.image.opengles.OpenGLESImage;
import org.allbinary.image.opengles.OpenGLESImageExclusionUtil;

// Shares image operations between the SWT and OpenGL implementations. 
class SwtOpenGLESImageBridge {
    public function new() {
    }

    public static function addImage(util : OpenGLUtil, image : Image) : Image {
        return util.addImage(image);
    }

    public static function isCustomScaling(util : OpenGLESImageExclusionUtil, image : Image) : Bool {
        return util.isCustomScaling(image);
    }

    public static function getOpenGLESImage(image : Image) : OpenGLESImage {
        return (cast image : OpenGLESImage);
    }

    public static function getBitmapImage(image : OpenGLESImage) : Image {
        return image.openGLBitmap.getImage();
    }

    public static function asImage(image : OpenGLESImage) : Image {
        return image;
    }

}

