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
package org.allbinary.graphics.color;

//import java.awt.Color;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ColorUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ColorUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ColorUtil;
    private static function get_instance() : ColorUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ColorUtil
    #else
    private static final instance : ColorUtil = new ColorUtil()
    #end
    ;
    public static function getInstance() : ColorUtil {
        return ColorUtil.instance;
    }

    public function isGreyishOrWhiteLike(color : Color) : Bool {
        if (jre.lang.JavaMath.abs(color.getRed() - color.getGreen()) > 20 || jre.lang.JavaMath.abs(color.getRed() - color.getBlue()) > 20 || jre.lang.JavaMath.abs(color.getGreen() - color.getBlue()) > 20) {
            return false;
        }
        return true;
    }

    public function isDark(color : Color) : Bool {
        if (color.getRed() < 0x77 && color.getRed() < 0x77 && color.getRed() < 0x77) {
            return true;
        }
        return false;
    }

    public function new() {
    }
}

