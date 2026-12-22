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
package org.allbinary.image.opengles;

import javax.microedition.khronos.opengles.GL;
import javax.microedition.khronos.opengles.GL10;
import javax.microedition.khronos.opengles.GL11;
import javax.microedition.khronos.opengles.GL11Ext;
import javax.microedition.lcdui.Image;
import org.allbinary.graphics.displayable.DisplayInfoSingleton;
import org.allbinary.graphics.displayable.event.DisplayChangeEvent;
import org.allbinary.graphics.opengles.OpenGLLogUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.platform.graphics.PlatformBitmapBaseFactory;
import org.allbinary.platform.opengles.PlatformTextureBaseFactory;

//Many devices don't support this even though it is supposed to
class OpenGLESGL11ExtImage extends OpenGLESImage {
    public final logUtil_OpenGLESGL11ExtImage : LogUtil;
    private var a : Int = 0;
    private final rectangle : haxe.ds.Vector<Int>;
    public function new(image : Image, bitmapFactory : PlatformBitmapBaseFactory, textureFactory : PlatformTextureBaseFactory) {
        super(image, bitmapFactory, textureFactory);
        this.logUtil_OpenGLESGL11ExtImage = LogUtil.getInstance();
        this.onDisplayChangeEvent(DisplayInfoSingleton.getInstance().displayChangeEvent);
        this.rectangle = haxe.ds.Vector.fromArrayCopy(([0, this.getHeight(), this.getWidth(), -this.getHeight()] : Array<Int>));
    }

    public function onDisplayChangeEvent(displayChangeEvent : DisplayChangeEvent) : Void {
        try {
            this.logUtil_OpenGLESGL11ExtImage.putF(this.commonStrings.START, this, "onResize");
            this.a = DisplayInfoSingleton.getInstance().getLastHeight() - this.getHeight();
        } catch (e : haxe.Exception) {
            this.logUtil_OpenGLESGL11ExtImage.put(this.commonStrings.EXCEPTION, this, "onResize", e);
        }
    }

    public override function set(gl : GL) : Void {
        this.onDisplayChangeEvent(DisplayInfoSingleton.getInstance().displayChangeEvent);
        final gl11 : GL11 = (cast gl : GL11);
        if (super.initTexture(gl11)) {
            this.textureFactory.load(gl11, javax.microedition.khronos.opengles.GL10.GL10Fields.GL_TEXTURE_2D, 0, this, 0, true);
            gl11.glTexParameteriv(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_TEXTURE_2D, javax.microedition.khronos.opengles.GL11Ext.GL11ExtFields.GL_TEXTURE_CROP_RECT_OES, this.rectangle, 0);
            gl11.glDisable(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_TEXTURE_2D);
            OpenGLLogUtil.getInstance().logError(gl11, this);
        }
    }

    public override function draw(gl : GL10, x : Int, y : Int, z : Int) : Void {
        gl.glEnable(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_TEXTURE_2D);
        gl.glBindTexture(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_TEXTURE_2D, this.openGLESImageProperties.textureID);
        final gl11Ext : GL11Ext = (cast gl : GL11Ext);
        gl11Ext.glDrawTexfOES(x, (this.a - y), z, jre.lang.JavaNumber.toFloat(this.getWidth()), jre.lang.JavaNumber.toFloat(this.getHeight()));
        gl.glDisable(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_TEXTURE_2D);
    }

}

