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

import jre.nio.ByteBuffer;
import jre.nio.ByteOrder;
import jre.nio.FloatBuffer;
import javax.microedition.khronos.opengles.GL;
import javax.microedition.khronos.opengles.GL10;
import javax.microedition.lcdui.Image;
import org.allbinary.graphics.displayable.DisplayInfoSingleton;
import org.allbinary.graphics.opengles.OpenGLLogUtil;
import org.allbinary.opengles.GLUtil;
import org.allbinary.platform.graphics.PlatformBitmapBaseFactory;
import org.allbinary.platform.opengles.PlatformTextureBaseFactory;

@:allow(org.allbinary.image.opengles) class OGLESGL10I_Anon_realOpenGLESImag_1ukr22u extends OpenGLESImageDraw {
    public var jouter : OpenGLESGL10Image;
    public function new(jouter : OpenGLESGL10Image) {
        super();
        this.jouter = jouter;
        this.glUtil = GLUtil.getInstance();
        this.displayInfoSingleton = DisplayInfoSingleton.getInstance();
        this.textureVertexFloatBuffer = jouter.textureVertexFloatBuffer;
        this.regionTextureRectangleFloatArray = haxe.ds.Vector.fromArrayCopy([for (index in 0...8) 0.0]);
        this.regionTextureVertexFloatBuffer = ByteBuffer.allocateDirect(4 * 4 * 2).order(ByteOrder.nativeOrder()).asFloatBuffer();
        this.regionRectangleFloatArray = haxe.ds.Vector.fromArrayCopy([0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0]);
        this.regionRectangleVertexFloatBuffer = ByteBuffer.allocateDirect(4 * 4 * 3).order(ByteOrder.nativeOrder()).asFloatBuffer();
        this.openGLESImageProperties = jouter.openGLESImageProperties;
    }

    private final glUtil : GLUtil;
    private final displayInfoSingleton : DisplayInfoSingleton;
    private final textureVertexFloatBuffer : FloatBuffer;
    private final regionTextureRectangleFloatArray : haxe.ds.Vector<Float>;
    private final regionTextureVertexFloatBuffer : FloatBuffer;
    private final regionRectangleFloatArray : haxe.ds.Vector<Float>;
    public final regionRectangleVertexFloatBuffer : FloatBuffer;
    public final openGLESImageProperties : OpenGLESImageProperties;
    public override function drawRegion(gl : GL10, viewHeight : Int, x_src : Float, y_src : Float, width : Float, height : Float, x : Int, y : Int, z : Int) : Void {
        final imageWidth : Int = jouter.getWidth();
        final imageHeight : Int = jouter.getHeight();
        this.regionRectangleFloatArray[7] = viewHeight;
        this.regionRectangleFloatArray[1] = this.regionRectangleFloatArray[7] - height;
        this.regionRectangleFloatArray[3] = width;
        this.regionRectangleFloatArray[4] = this.regionRectangleFloatArray[1];
        this.regionRectangleFloatArray[9] = this.regionRectangleFloatArray[3];
        this.regionRectangleFloatArray[10] = this.regionRectangleFloatArray[7];
        this.regionTextureRectangleFloatArray[0] = x_src / imageWidth;
        this.regionTextureRectangleFloatArray[1] = (y_src + height) / imageHeight;
        this.regionTextureRectangleFloatArray[2] = (x_src + width) / imageWidth;
        this.regionTextureRectangleFloatArray[3] = this.regionTextureRectangleFloatArray[1];
        this.regionTextureRectangleFloatArray[4] = this.regionTextureRectangleFloatArray[0];
        this.regionTextureRectangleFloatArray[5] = y_src / imageHeight;
        this.regionTextureRectangleFloatArray[6] = this.regionTextureRectangleFloatArray[2];
        this.regionTextureRectangleFloatArray[7] = this.regionTextureRectangleFloatArray[5];
        final u_center : Float = (this.regionTextureRectangleFloatArray[0] + this.regionTextureRectangleFloatArray[2]) / 2.0;
        final v_center : Float = (this.regionTextureRectangleFloatArray[5] + this.regionTextureRectangleFloatArray[1]) / 2.0;
        this.glUtil.rotateUVs(this.regionTextureRectangleFloatArray, jre.lang.JavaNumber.toFloat(-this.openGLESImageProperties.angle), u_center, v_center);
        gl.glPushMatrix();
        final imageProcessor : OpenGLESImageProcessor = jouter.imageProcessor;
        jouter.openGLESImageTranslate.translate(gl, jouter, x, -y);
        imageProcessor.scale(gl, this.openGLESImageProperties.scaleX, this.openGLESImageProperties.scaleY);
        imageProcessor.colorMask(gl, this.openGLESImageProperties.redf, this.openGLESImageProperties.greenf, this.openGLESImageProperties.bluef, this.openGLESImageProperties.alphaf);
        jouter.openGLESImageTranslate.translate2(gl, jouter);
        this.regionRectangleVertexFloatBuffer.put(this.regionRectangleFloatArray);
        this.glUtil.position(this.regionRectangleVertexFloatBuffer, 0);
        gl.glVertexPointer(3, javax.microedition.khronos.opengles.GL10.GL10Fields.GL_FLOAT, 0, this.regionRectangleVertexFloatBuffer);
        gl.glEnableClientState(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_VERTEX_ARRAY);
        gl.glEnable(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_TEXTURE_2D);
        gl.glBindTexture(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_TEXTURE_2D, this.openGLESImageProperties.textureID);
        gl.glEnableClientState(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_TEXTURE_COORD_ARRAY);
        this.regionTextureVertexFloatBuffer.put(this.regionTextureRectangleFloatArray);
        this.glUtil.position(this.regionTextureVertexFloatBuffer, 0);
        gl.glTexCoordPointer(2, javax.microedition.khronos.opengles.GL10.GL10Fields.GL_FLOAT, 0, this.regionTextureVertexFloatBuffer);
        gl.glDrawArrays(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_TRIANGLE_STRIP, 0, 4);
        gl.glDisableClientState(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_VERTEX_ARRAY);
        gl.glDisableClientState(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_TEXTURE_COORD_ARRAY);
        gl.glDisable(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_TEXTURE_2D);
        gl.glPopMatrix();
    }

    public override function draw(gl : GL10, x : Int, y : Int, z : Int) : Void {
        final width : Int = jouter.getWidth();
        final height : Int = jouter.getHeight();
        this.regionRectangleFloatArray[7] = jre.lang.JavaNumber.toFloat(this.displayInfoSingleton.getLastHeight());
        this.regionRectangleFloatArray[1] = this.regionRectangleFloatArray[7] - height;
        this.regionRectangleFloatArray[3] = width;
        this.regionRectangleFloatArray[4] = this.regionRectangleFloatArray[1];
        this.regionRectangleFloatArray[9] = this.regionRectangleFloatArray[3];
        this.regionRectangleFloatArray[10] = this.regionRectangleFloatArray[7];
        this.regionTextureRectangleFloatArray[0] = 0.0;
        this.regionTextureRectangleFloatArray[1] = 1.0;
        this.regionTextureRectangleFloatArray[2] = 1.0;
        this.regionTextureRectangleFloatArray[3] = 1.0;
        this.regionTextureRectangleFloatArray[4] = 0.0;
        this.regionTextureRectangleFloatArray[5] = 0.0;
        this.regionTextureRectangleFloatArray[6] = 1.0;
        this.regionTextureRectangleFloatArray[7] = 0.0;
        gl.glPushMatrix();
        jouter.openGLESImageTranslate.translate(gl, jouter, x, -y);
        final imageProcessor : OpenGLESImageProcessor = jouter.imageProcessor;
        imageProcessor.scale(gl, this.openGLESImageProperties.scaleX, this.openGLESImageProperties.scaleY);
        imageProcessor.colorMask(gl, this.openGLESImageProperties.redf, this.openGLESImageProperties.greenf, this.openGLESImageProperties.bluef, this.openGLESImageProperties.alphaf);
        jouter.openGLESImageTranslate.translate2(gl, jouter);
        this.regionRectangleVertexFloatBuffer.put(this.regionRectangleFloatArray);
        this.glUtil.position(this.regionRectangleVertexFloatBuffer, 0);
        gl.glVertexPointer(3, javax.microedition.khronos.opengles.GL10.GL10Fields.GL_FLOAT, 0, this.regionRectangleVertexFloatBuffer);
        gl.glEnableClientState(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_VERTEX_ARRAY);
        gl.glEnable(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_TEXTURE_2D);
        gl.glBindTexture(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_TEXTURE_2D, this.openGLESImageProperties.textureID);
        gl.glEnableClientState(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_TEXTURE_COORD_ARRAY);
        this.glUtil.rotateUVs(this.regionTextureRectangleFloatArray, jre.lang.JavaNumber.toFloat(-this.openGLESImageProperties.angle), 0.5, 0.5);
        this.glUtil.position(this.textureVertexFloatBuffer, 0);
        this.textureVertexFloatBuffer.put(this.regionTextureRectangleFloatArray);
        this.glUtil.position(this.textureVertexFloatBuffer, 0);
        gl.glTexCoordPointer(2, javax.microedition.khronos.opengles.GL10.GL10Fields.GL_FLOAT, 0, this.textureVertexFloatBuffer);
        gl.glDrawArrays(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_TRIANGLE_STRIP, 0, 4);
        gl.glDisableClientState(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_VERTEX_ARRAY);
        gl.glDisableClientState(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_TEXTURE_COORD_ARRAY);
        gl.glDisable(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_TEXTURE_2D);
        gl.glPopMatrix();
    }

}

