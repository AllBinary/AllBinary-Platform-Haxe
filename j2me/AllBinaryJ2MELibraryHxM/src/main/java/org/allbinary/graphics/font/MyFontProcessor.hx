/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
package org.allbinary.graphics.font;

import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class MyFontProcessor {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new MyFontProcessor();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public static function defaultCharWidth(font : Font) : Int {
        return font.charWidth("C".code);
    }

    public static function defaultStringWidth(font : Font, size : Int) : Int {
        return MyFontProcessor.defaultCharWidth(font) * size;
    }

    #if cpp
    private static var jvalue_instance : MyFontProcessor;
    private static function get_instance() : MyFontProcessor { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : MyFontProcessor
    #else
    private static final instance : MyFontProcessor = new MyFontProcessor()
    #end
    ;
    public static function getInstance() : MyFontProcessor {
        return MyFontProcessor.instance;
    }

    public function process(graphics : Graphics) : Void {
    }

    public function new() {
    }
}

