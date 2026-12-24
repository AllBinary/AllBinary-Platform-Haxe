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

import jre.io.InputStream;
import javax.microedition.khronos.opengles.GL10;
import javax.microedition.lcdui.Image;
import javax.microedition.lcdui.NullImage;
import org.allbinary.device.NullGL10;
import org.allbinary.graphics.opengles.renderer.AllBinaryRendererBase3;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.image.ImageCache;
import org.allbinary.image.ImageCacheFactory;
import org.allbinary.image.PreResourceImageUtil;
import org.allbinary.thread.SynchObject;

//ImageCacheOpenGLESJavaLibrary
class OpenGLImageCache extends ImageCache {
    private final imageCache : ImageCache;
    private final preResourceImageUtil : PreResourceImageUtil;
    private var gl : GL10;
    private final lock_OpenGLImageCache : SynchObject;
    private final list : BasicArrayList;
    private var renderer : AllBinaryRendererBase3;
    public function new() {
        super();
        this.imageCache = ImageCacheFactory.getInstance();
        this.preResourceImageUtil = PreResourceImageUtil.getInstance();
        this.gl = NullGL10.NULL_GL10;
        this.lock_OpenGLImageCache = new SynchObject();
        this.list = new BasicArrayListD();
        this.renderer = new AllBinaryRendererBase3();
    }

    public override function addListener(renderer : Any) : Void {
        this.renderer = (cast renderer : AllBinaryRendererBase3);
    }

    // throws Exception
    public function update(gl : GL10) : Void {
        this.gl = gl;
        {
        #if (cpp && allbinary_swt)
        var jmonitorN66346 = jre.lang.JavaMonitor.enter(this.lock_OpenGLImageCache);
        untyped __cpp__('struct JScopeN66346 { ::jre::lang::JavaMonitor lock; ~JScopeN66346() { lock->leave(); } } jscopeN66346{ {0} }', jmonitorN66346);
        #end
            {
                var index : Int = this.list.size() - 1;
                while (index >= 0) {
                var openGLESImage : OpenGLESImage = ((cast this.list.objectArray[index] : OpenGLESImage));
                if (openGLESImage != OpenGLESImage.NULL_OPENGL_IMAGE) {
                    openGLESImage.set(gl);
                }
                    index--;
                }
            }
        }
    }

    // throws Exception
    public override function createImage_String_int_int(caller : String, width : Int, height : Int) : Image {
        var textureSize : Int = width;
        if (height > width) {
            textureSize = height;
        }
        while ((textureSize % 4) != 0) {
            textureSize++;
        }
        width = textureSize;
        height = textureSize;
        final image2 : Image = this.imageCache.get_String_int_int(caller, width, height);
        final image : Image = this.preResourceImageUtil.encapsulate(image2);
        {
        #if (cpp && allbinary_swt)
        var jmonitorN67010 = jre.lang.JavaMonitor.enter(this.lock_OpenGLImageCache);
        untyped __cpp__('struct JScopeN67010 { ::jre::lang::JavaMonitor lock; ~JScopeN67010() { lock->leave(); } } jscopeN67010{ {0} }', jmonitorN67010);
        #end
            if (image != NullImage.NULL_IMAGE) {
                this.list.add(image);
            }
        }
        return image;
    }

    // throws Exception
    public override function createImageFromInputStream(key : Any, inputStream : InputStream) : Image {
        final cachedImage : Image = this.imageCache.getWithKey(key);
        final image : Image = this.preResourceImageUtil.encapsulate(cachedImage);
        {
        #if (cpp && allbinary_swt)
        var jmonitorN67359 = jre.lang.JavaMonitor.enter(this.lock_OpenGLImageCache);
        untyped __cpp__('struct JScopeN67359 { ::jre::lang::JavaMonitor lock; ~JScopeN67359() { lock->leave(); } } jscopeN67359{ {0} }', jmonitorN67359);
        #end
            if (image != NullImage.NULL_IMAGE) {
                this.list.add(image);
            }
        }
        return image;
    }

    public function getGlP() : GL10 {
        return this.gl;
    }

    public override function init_Image(image : Image) : Void {
        try {
            {
        #if (cpp && allbinary_swt)
        var jmonitorN67631 = jre.lang.JavaMonitor.enter(this.lock_OpenGLImageCache);
        untyped __cpp__('struct JScopeN67631 { ::jre::lang::JavaMonitor lock; ~JScopeN67631() { lock->leave(); } } jscopeN67631{ {0} }', jmonitorN67631);
        #end
                if (this.list.contains(image)) {
                    throw new jre.lang.JavaException();
                }
                this.list.add(image);
            }
            this.renderer.add(image);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e);
        }
    }

}

