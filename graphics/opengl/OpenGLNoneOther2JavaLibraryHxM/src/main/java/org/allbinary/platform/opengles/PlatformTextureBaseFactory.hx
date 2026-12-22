/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
package org.allbinary.platform.opengles;

import javax.microedition.khronos.opengles.GL10;
import javax.microedition.lcdui.Image;
import org.allbinary.string.CommonStrings;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class PlatformTextureBaseFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_PLATFORM_TEXTURE_BASE_FACTORY = new PlatformTextureBaseFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_PLATFORM_TEXTURE_BASE_FACTORY : PlatformTextureBaseFactory;
    private static function get_NULL_PLATFORM_TEXTURE_BASE_FACTORY() : PlatformTextureBaseFactory { ensureJavaStaticFields(); return jvalue_NULL_PLATFORM_TEXTURE_BASE_FACTORY; }
    public static var NULL_PLATFORM_TEXTURE_BASE_FACTORY(get, never) : PlatformTextureBaseFactory
    #else
    public static final NULL_PLATFORM_TEXTURE_BASE_FACTORY : PlatformTextureBaseFactory = new PlatformTextureBaseFactory()
    #end
    ;
    public final commonStrings : CommonStrings = CommonStrings.getInstance();
    public function load(gl : GL10, target : Int, level : Int, image : Image, border : Int, flip : Bool) : Void {
    }

    public function new() {
    }
}

