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

@:allow(org.allbinary.image.opengles) class OpenGLESGL10Image extends OpenGLESImage {
    private final textureVertexFloatBuffer : FloatBuffer;
    private final realOpenGLESImageDraw : OpenGLESImageDraw;
    private var openGLESImageDraw : OpenGLESImageDraw;
    public function new(image : Image, bitmapFactory : PlatformBitmapBaseFactory, textureFactory : PlatformTextureBaseFactory) {
        super(image, bitmapFactory, textureFactory);
        this.textureVertexFloatBuffer = ByteBuffer.allocateDirect(4 * 4 * 2).order(ByteOrder.nativeOrder()).asFloatBuffer();
        this.realOpenGLESImageDraw = new OGLESGL10I_Anon_realOpenGLESImag_1ukr22u(this);
        this.openGLESImageDraw = OpenGLESImageDraw.getInstance();
        this.initVertices();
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
            this.openGLESImageDraw = this.realOpenGLESImageDraw;
            OpenGLLogUtil.getInstance().logError(gl10, this);
        }
    }

    public override function drawRegion(gl : GL10, viewHeight : Int, x_src : Float, y_src : Float, width : Float, height : Float, x : Int, y : Int, z : Int) : Void {
        this.openGLESImageDraw.drawRegion(gl, viewHeight, x_src, y_src, width, height, x, y, z);
    }

    public override function draw(gl : GL10, x : Int, y : Int, z : Int) : Void {
        this.openGLESImageDraw.draw(gl, x, y, z);
    }

}

