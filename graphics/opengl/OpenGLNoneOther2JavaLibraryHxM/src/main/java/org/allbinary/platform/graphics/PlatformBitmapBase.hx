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
import javax.microedition.lcdui.NullImage;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.BasicColorFactory;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class PlatformBitmapBase {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_PLATFORM_BITMAP_BASE = new PlatformBitmapBase();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_PLATFORM_BITMAP_BASE : PlatformBitmapBase;
    private static function get_NULL_PLATFORM_BITMAP_BASE() : PlatformBitmapBase { ensureJavaStaticFields(); return jvalue_NULL_PLATFORM_BITMAP_BASE; }
    public static var NULL_PLATFORM_BITMAP_BASE(get, never) : PlatformBitmapBase
    #else
    public static final NULL_PLATFORM_BITMAP_BASE : PlatformBitmapBase = new PlatformBitmapBase()
    #end
    ;
    public var alpha : Int = 255;
    public var basicColor : BasicColor = BasicColorFactory.getInstance().NULL_COLOR;
    public function getWidth() : Int {
        return 0;
    }

    public function getHeight() : Int {
        return 0;
    }

    public function getImage() : Image {
        return NullImage.NULL_IMAGE;
    }

    public function new() {
    }
}

