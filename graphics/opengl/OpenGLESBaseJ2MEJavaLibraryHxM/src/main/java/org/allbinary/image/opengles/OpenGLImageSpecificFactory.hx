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

import org.allbinary.logic.communication.log.PreLogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class OpenGLImageSpecificFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new OpenGLImageSpecificFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : OpenGLImageSpecificFactory;
    private static function get_instance() : OpenGLImageSpecificFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : OpenGLImageSpecificFactory
    #else
    private static final instance : OpenGLImageSpecificFactory = new OpenGLImageSpecificFactory()
    #end
    ;
    private var imageFactory : OpenGLImageFactory = OpenGLImageFactory.NULL_OPENGL_IMAGE_FACTORY;
    public var updating : Bool = false;
    public static function getInstance() : OpenGLImageSpecificFactory {
        return OpenGLImageSpecificFactory.instance;
    }

    public function setImageFactory(imageFactory : OpenGLImageFactory) : Void {
        this.imageFactory = imageFactory;
        PreLogUtil.put(Std.string(new StringMaker().append("Selected Image Factory: ").append(StringUtil.getInstance().toString(this.imageFactory))), this, "setImageFactory");
    }

    public function getImageFactory() : OpenGLImageFactory {
        return this.imageFactory;
    }

    public function new() {
    }
}

