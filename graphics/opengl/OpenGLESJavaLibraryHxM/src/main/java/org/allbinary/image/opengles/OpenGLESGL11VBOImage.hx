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
import org.allbinary.graphics.opengles.OpenGLLogUtil;
import org.allbinary.graphics.displayable.DisplayInfoSingleton;
import org.allbinary.opengles.GLUtil;
import org.allbinary.platform.graphics.PlatformBitmapBaseFactory;
import org.allbinary.platform.opengles.PlatformTextureBaseFactory;

//This is not actually VBO impl
class OpenGLESGL11VBOImage extends OpenGLESImage {
    private final glUtil : GLUtil;
    private var textureVertexFloatBuffer : FloatBuffer;
    public function new(image : Image, bitmapFactory : PlatformBitmapBaseFactory, textureFactory : PlatformTextureBaseFactory) {
        super(image, bitmapFactory, textureFactory);
        this.glUtil = GLUtil.getInstance();
        this.textureVertexFloatBuffer = ByteBuffer.allocateDirect(4 * 4 * 2).order(ByteOrder.nativeOrder()).asFloatBuffer();
        this.regionRectangleFloatArray = haxe.ds.Vector.fromArrayCopy(([0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0] : Array<Float>));
        this.regionRectangleVertexFloatBuffer = ByteBuffer.allocateDirect(4 * 4 * 3).order(ByteOrder.nativeOrder()).asFloatBuffer();
        this.regionTextureRectangleFloatArray = haxe.ds.Vector.fromArrayCopy([for (index in 0...8) 0.0]);
        this.regionTextureVertexFloatBuffer = ByteBuffer.allocateDirect(4 * 4 * 2).order(ByteOrder.nativeOrder()).asFloatBuffer();
        this.initVertices();
        this.regionRectangleVertexFloatBuffer.put(FloatBuffer.wrap(this.regionRectangleFloatArray));
        this.regionTextureVertexFloatBuffer.put(FloatBuffer.wrap(this.regionTextureRectangleFloatArray));
    }

    public function initVertices() : Void {
        this.textureVertexFloatBuffer.put(0.0);
        this.textureVertexFloatBuffer.put(1.0);
        this.textureVertexFloatBuffer.put(1.0);
        this.textureVertexFloatBuffer.put(1.0);
        this.textureVertexFloatBuffer.put(0.0);
        this.textureVertexFloatBuffer.put(0.0);
        this.textureVertexFloatBuffer.put(1.0);
        this.textureVertexFloatBuffer.put(0.0);
        this.textureVertexFloatBuffer.rewind();
    }

    public override function set(gl : GL) : Void {
        final gl10 : GL10 = (cast gl : GL10);
        if (super.initTexture(gl10)) {
            this.textureFactory.load(gl10, javax.microedition.khronos.opengles.GL10.GL10Fields.GL_TEXTURE_2D, 0, this, 0, true);
            gl10.glDisable(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_TEXTURE_2D);
            OpenGLLogUtil.getInstance().logError(gl10, this);
        }
    }

    public final regionRectangleFloatArray : haxe.ds.Vector<Float>;
    public var regionRectangleVertexFloatBuffer : FloatBuffer;
    private final regionTextureRectangleFloatArray : haxe.ds.Vector<Float>;
    private var regionTextureVertexFloatBuffer : FloatBuffer;
    public override function drawRegion(gl : GL10, viewHeight : Int, x_src : Float, y_src : Float, width : Float, height : Float, x : Int, y : Int, z : Int) : Void {
        this.regionRectangleFloatArray[0] = x;
        this.regionRectangleFloatArray[7] = viewHeight - y;
        this.regionRectangleFloatArray[1] = this.regionRectangleFloatArray[7] - height;
        this.regionRectangleFloatArray[3] = x + width;
        this.regionRectangleFloatArray[4] = this.regionRectangleFloatArray[1];
        this.regionRectangleFloatArray[6] = x;
        this.regionRectangleFloatArray[9] = this.regionRectangleFloatArray[3];
        this.regionRectangleFloatArray[10] = this.regionRectangleFloatArray[7];
        this.regionTextureRectangleFloatArray[0] = x_src/ jre.lang.JavaNumber.toFloat(this.getWidth());
        this.regionTextureRectangleFloatArray[1] = (y_src + height)/ jre.lang.JavaNumber.toFloat(this.getHeight());
        this.regionTextureRectangleFloatArray[2] = (x_src + width)/ jre.lang.JavaNumber.toFloat(this.getWidth());
        this.regionTextureRectangleFloatArray[3] = this.regionTextureRectangleFloatArray[1];
        this.regionTextureRectangleFloatArray[4] = this.regionTextureRectangleFloatArray[0];
        this.regionTextureRectangleFloatArray[5] = y_src/ jre.lang.JavaNumber.toFloat(this.getHeight());
        this.regionTextureRectangleFloatArray[6] = this.regionTextureRectangleFloatArray[2];
        this.regionTextureRectangleFloatArray[7] = this.regionTextureRectangleFloatArray[5];
        this.glUtil.position(this.regionRectangleVertexFloatBuffer, 0);
        gl.glVertexPointer(3, javax.microedition.khronos.opengles.GL10.GL10Fields.GL_FLOAT, 0, this.regionRectangleVertexFloatBuffer);
        gl.glEnableClientState(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_VERTEX_ARRAY);
        gl.glEnable(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_TEXTURE_2D);
        gl.glBindTexture(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_TEXTURE_2D, this.openGLESImageProperties.textureID);
        gl.glEnableClientState(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_TEXTURE_COORD_ARRAY);
        this.glUtil.position(this.regionTextureVertexFloatBuffer, 0);
        gl.glTexCoordPointer(2, javax.microedition.khronos.opengles.GL10.GL10Fields.GL_FLOAT, 0, this.regionTextureVertexFloatBuffer);
        gl.glDrawArrays(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_TRIANGLE_STRIP, 0, 4);
        gl.glDisableClientState(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_VERTEX_ARRAY);
        gl.glDisableClientState(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_TEXTURE_COORD_ARRAY);
        gl.glDisable(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_TEXTURE_2D);
    }

    public override function draw(gl : GL10, x : Int, y : Int, z : Int) : Void {
        this.regionRectangleFloatArray[0] = x;
        this.regionRectangleFloatArray[7] = jre.lang.JavaNumber.toFloat((DisplayInfoSingleton.getInstance().getLastHeight() - y));
        this.regionRectangleFloatArray[1] = this.regionRectangleFloatArray[7]- jre.lang.JavaNumber.toFloat(this.getHeight());
        this.regionRectangleFloatArray[3] = jre.lang.JavaNumber.toFloat((x + this.getWidth()));
        this.regionRectangleFloatArray[4] = this.regionRectangleFloatArray[1];
        this.regionRectangleFloatArray[6] = x;
        this.regionRectangleFloatArray[9] = this.regionRectangleFloatArray[3];
        this.regionRectangleFloatArray[10] = this.regionRectangleFloatArray[7];
        this.glUtil.position(this.regionRectangleVertexFloatBuffer, 0);
        gl.glVertexPointer(3, javax.microedition.khronos.opengles.GL10.GL10Fields.GL_FLOAT, 0, this.regionRectangleVertexFloatBuffer);
        gl.glEnableClientState(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_VERTEX_ARRAY);
        gl.glEnable(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_TEXTURE_2D);
        gl.glBindTexture(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_TEXTURE_2D, this.openGLESImageProperties.textureID);
        gl.glEnableClientState(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_TEXTURE_COORD_ARRAY);
        this.glUtil.position(this.textureVertexFloatBuffer, 0);
        gl.glTexCoordPointer(2, javax.microedition.khronos.opengles.GL10.GL10Fields.GL_FLOAT, 0, this.textureVertexFloatBuffer);
        gl.glDrawArrays(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_TRIANGLE_STRIP, 0, 4);
        gl.glDisableClientState(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_VERTEX_ARRAY);
        gl.glDisableClientState(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_TEXTURE_COORD_ARRAY);
        gl.glDisable(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_TEXTURE_2D);
    }

}

