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
import javax.microedition.lcdui.Image;
import javax.microedition.lcdui.NullImage;
import javax.microedition.lcdui.OpenGLESPostLoadPlatformImage;
import javax.microedition.lcdui.PostLoadImageProcessor;
import org.allbinary.graphics.GraphicsStrings;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.platform.graphics.PlatformBitmapBase;
import org.allbinary.platform.graphics.PlatformBitmapBaseFactory;
import org.allbinary.platform.opengles.PlatformTextureBaseFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

//OpenGLESSWTJOGLImageJavaLibrary
#if cpp
@:cppFileCode('#include <mutex>')
#end
class OpenGLESImage extends Image implements OpenGLSurfaceChangedInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_OPENGL_IMAGE = new OpenGLESImage(NullImage.NULL_IMAGE, PlatformBitmapBaseFactory.NULL_PLATFORM_BITMAP_BASE_FACTORY, PlatformTextureBaseFactory.NULL_PLATFORM_TEXTURE_BASE_FACTORY);
            jvalue_texture2dList = new BasicArrayListD();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_OPENGL_IMAGE : OpenGLESImage;
    private static function get_NULL_OPENGL_IMAGE() : OpenGLESImage { ensureJavaStaticFields(); return jvalue_NULL_OPENGL_IMAGE; }
    public static var NULL_OPENGL_IMAGE(get, never) : OpenGLESImage
    #else
    public static final NULL_OPENGL_IMAGE : OpenGLESImage = new OpenGLESImage(NullImage.NULL_IMAGE, PlatformBitmapBaseFactory.NULL_PLATFORM_BITMAP_BASE_FACTORY, PlatformTextureBaseFactory.NULL_PLATFORM_TEXTURE_BASE_FACTORY)
    #end
    ;
    public final logUtil : LogUtil;
    #if cpp
    private static var jvalue_texture2dList : BasicArrayList;
    private static function get_texture2dList() : BasicArrayList { ensureJavaStaticFields(); return jvalue_texture2dList; }
    public static var texture2dList(get, never) : BasicArrayList
    #else
    public static final texture2dList : BasicArrayList = new BasicArrayListD()
    #end
    ;
    public final commonStrings : CommonStrings;
    public final textureFactory : PlatformTextureBaseFactory;
    public final openGLBitmap : PlatformBitmapBase;
    public var imageProcessor : OpenGLESImageProcessor;
    public var openGLESImageTranslate : OpenGLESImageTranslate;
    public final openGLESImageProperties : OpenGLESImageProperties;
    public function new(image : Image, bitmapFactory : PlatformBitmapBaseFactory, textureFactory : PlatformTextureBaseFactory) {
        super(image.getName(), PostLoadImageProcessor.NULL_POST_LOAD_IMAGE_PROCESSOR);
        this.logUtil = LogUtil.getInstance();
        this.commonStrings = CommonStrings.getInstance();
        this.imageProcessor = OpenGLESImageProcessor.getInstance();
        this.openGLESImageTranslate = OpenGLESImageTranslate.getInstance();
        this.openGLESImageProperties = new OpenGLESImageProperties();
        this.openGLBitmap = bitmapFactory.createBitmap_Image(image);
        this.textureFactory = textureFactory;
        OpenGLImageCacheFactory.getInstance().init(this);
        this.platformImage = OpenGLESPostLoadPlatformImage.getInstance();
    }

    public override function getHeight() : Int {
        return jre.lang.JavaNumber.toInt((this.openGLBitmap.getHeight() * this.openGLESImageProperties.scaleY2));
    }

    public override function getWidth() : Int {
        return jre.lang.JavaNumber.toInt((this.openGLBitmap.getWidth() * this.openGLESImageProperties.scaleX2));
    }

    // throws Exception
    public function set(gl : GL) : Void {
        throw new jre.lang.JavaException(this.commonStrings.NOT_IMPLEMENTED);
    }

    public function initTexture(gl : GL10) : Bool {
        if (!OpenGLESImage.texture2dList.contains(this)) {
            OpenGLESImage.texture2dList.add(this);
            final textures : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...1) 0]);
            gl.glEnable(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_TEXTURE_2D);
            if (this.openGLESImageProperties.textureID != -1) {
                textures[0] = this.openGLESImageProperties.textureID;
                gl.glDeleteTextures(1, textures, 0);
            }
            gl.glGenTextures(1, textures, 0);
            this.openGLESImageProperties.textureID = textures[0];
            gl.glBindTexture(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_TEXTURE_2D, this.openGLESImageProperties.textureID);
            gl.glTexParameterf(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_TEXTURE_2D, javax.microedition.khronos.opengles.GL10.GL10Fields.GL_TEXTURE_MIN_FILTER, javax.microedition.khronos.opengles.GL10.GL10Fields.GL_NEAREST);
            gl.glTexParameterf(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_TEXTURE_2D, javax.microedition.khronos.opengles.GL10.GL10Fields.GL_TEXTURE_WRAP_S, javax.microedition.khronos.opengles.GL10.GL10Fields.GL_CLAMP_TO_EDGE);
            gl.glTexParameterf(javax.microedition.khronos.opengles.GL10.GL10Fields.GL_TEXTURE_2D, javax.microedition.khronos.opengles.GL10.GL10Fields.GL_TEXTURE_WRAP_T, javax.microedition.khronos.opengles.GL10.GL10Fields.GL_CLAMP_TO_EDGE);
            return true;
        }
        return false;
    }

    public function drawRegion(gl : GL10, viewHeight : Int, x_src : Float, y_src : Float, width : Float, height : Float, x : Int, y : Int, z : Int) : Void {
    }

    public function draw(gl : GL10, x : Int, y : Int, z : Int) : Void {
    }

    public static final TYPE : Int = 4;
    public override function getType() : Int {
        return OpenGLESImage.TYPE;
    }

    public function toString() : String {
        final graphicsStrings : GraphicsStrings = GraphicsStrings.getInstance();
        return Std.string(new StringMaker().append(this.getName()).append(jre.lang.JavaObject.objectToString(this)).append(graphicsStrings.OPACITY).appendfloat(jre.lang.JavaNumber.toFloat(this.openGLESImageProperties.alphaf)));
    }

}

