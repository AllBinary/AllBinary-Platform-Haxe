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
package org.allbinary.graphics.font;

import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class FontDebugFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new FontDebugFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : FontDebugFactory;
    private static function get_instance() : FontDebugFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : FontDebugFactory
    #else
    private static final instance : FontDebugFactory = new FontDebugFactory()
    #end
    ;
    public static function getInstance() : FontDebugFactory {
        return FontDebugFactory.instance;
    }

    public function setFont(font : Font, graphics : Graphics) : Void {
        graphics.setFont(font);
    }

    public function new() {
    }
}

