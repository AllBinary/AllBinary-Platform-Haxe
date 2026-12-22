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
package org.allbinary.platform.graphics;

import javax.microedition.lcdui.Image;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class PlatformBitmapBaseFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_PLATFORM_BITMAP_BASE_FACTORY = new PlatformBitmapBaseFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_PLATFORM_BITMAP_BASE_FACTORY : PlatformBitmapBaseFactory;
    private static function get_NULL_PLATFORM_BITMAP_BASE_FACTORY() : PlatformBitmapBaseFactory { ensureJavaStaticFields(); return jvalue_NULL_PLATFORM_BITMAP_BASE_FACTORY; }
    public static var NULL_PLATFORM_BITMAP_BASE_FACTORY(get, never) : PlatformBitmapBaseFactory
    #else
    public static final NULL_PLATFORM_BITMAP_BASE_FACTORY : PlatformBitmapBaseFactory = new PlatformBitmapBaseFactory()
    #end
    ;
    public function createBitmap(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            return this.createBitmap_Image(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: createBitmap");
    }

    public function createBitmap_Image(image : Image) : PlatformBitmapBase {
        return PlatformBitmapBase.NULL_PLATFORM_BITMAP_BASE;
    }

    public function new() {
    }
}

