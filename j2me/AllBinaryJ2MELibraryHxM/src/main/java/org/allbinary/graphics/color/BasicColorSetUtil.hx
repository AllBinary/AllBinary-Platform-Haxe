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
package org.allbinary.graphics.color;

import javax.microedition.lcdui.Graphics;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class BasicColorSetUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new BasicColorSetUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : BasicColorSetUtil;
    private static function get_instance() : BasicColorSetUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : BasicColorSetUtil
    #else
    private static final instance : BasicColorSetUtil = new BasicColorSetUtil()
    #end
    ;
    public static function getInstance() : BasicColorSetUtil {
        return BasicColorSetUtil.instance;
    }

    public function new() {
    }

    public function setBasicColorP(graphics : Graphics, basicColor : BasicColor) : Void {
        graphics.setColor(jre.lang.JavaObject.intValue(basicColor));
    }

    public function setBasicColorP3(graphics : Graphics, basicColor : BasicColor, value : Int) : Void {
        graphics.setColor(value);
    }

}

