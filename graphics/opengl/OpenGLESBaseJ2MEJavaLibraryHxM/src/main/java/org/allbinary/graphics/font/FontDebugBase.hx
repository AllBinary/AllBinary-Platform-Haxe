// Generated Code Do Not Modify
package org.allbinary.graphics.font;

import javax.microedition.lcdui.Font;
import org.allbinary.logic.string.StringMaker;

//OpenGLESBaseJ2MEJavaLibrary
#if cpp
@:cppFileCode('#include <mutex>')
#end
class FontDebugBase {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instanceBase = new FontDebugBase();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instanceBase : FontDebugBase;
    private static function get_instanceBase() : FontDebugBase { ensureJavaStaticFields(); return jvalue_instanceBase; }
    private static var instanceBase(get, never) : FontDebugBase
    #else
    private static final instanceBase : FontDebugBase = new FontDebugBase()
    #end
    ;
    public static function getInstance() : FontDebugBase {
        return FontDebugBase.instanceBase;
    }

    public final SET_FONT : String = "setFont";
    public function debugMetrics(currentFont : Font, convertedTextSize : Float, displayMetrics : Any, stringBuffer : StringMaker) : Void {
    }

    public function debugDpi(densityDpi : Int, stringBuffer : StringMaker) : Void {
    }

    public function debugDimension(currentFont : Font, convertedTextSize : Float, longestDimensionTotalPixels : Int, stringBuffer : StringMaker) : Void {
    }

    public function new() {
    }
}

