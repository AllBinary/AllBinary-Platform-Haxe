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

import javax.microedition.lcdui.Image;
import org.allbinary.platform.graphics.PlatformBitmapBaseFactory;
import org.allbinary.platform.opengles.PlatformTextureBaseFactory;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class OpenGLImageFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_OPENGL_IMAGE_FACTORY = new OpenGLImageFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_OPENGL_IMAGE_FACTORY : OpenGLImageFactory;
    private static function get_NULL_OPENGL_IMAGE_FACTORY() : OpenGLImageFactory { ensureJavaStaticFields(); return jvalue_NULL_OPENGL_IMAGE_FACTORY; }
    private static function set_NULL_OPENGL_IMAGE_FACTORY(v : OpenGLImageFactory) : OpenGLImageFactory { ensureJavaStaticFields(); return jvalue_NULL_OPENGL_IMAGE_FACTORY = v; }
    public static var NULL_OPENGL_IMAGE_FACTORY(get, set) : OpenGLImageFactory
    #else
    public static var NULL_OPENGL_IMAGE_FACTORY : OpenGLImageFactory = new OpenGLImageFactory()
    #end
    ;
    public function getInstanceFor(image : Image, bitmapFactory : PlatformBitmapBaseFactory, textureFactory : PlatformTextureBaseFactory) : Image {
        throw new jre.lang.JavaException();
    }

    public function new() {
    }
}

