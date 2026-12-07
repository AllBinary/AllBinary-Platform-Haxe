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
package org.allbinary.animation.caption;

import javax.microedition.lcdui.Graphics;
import org.allbinary.animation.Animation;
import org.allbinary.graphics.color.BasicColor;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class CaptionAnimationHelperBase extends Animation {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_INSTANCE = new CaptionAnimationHelperBase();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_INSTANCE : CaptionAnimationHelperBase;
    private static function get_INSTANCE() : CaptionAnimationHelperBase { ensureJavaStaticFields(); return jvalue_INSTANCE; }
    public static var INSTANCE(get, never) : CaptionAnimationHelperBase
    #else
    public static final INSTANCE : CaptionAnimationHelperBase = new CaptionAnimationHelperBase()
    #end
    ;
    public function isShowing() : Bool {
        return false;
    }

    public function tick() : Void {
    }

    public function update(message : String, basicColor : BasicColor) : Void {
    }

    public override function paintXY(graphics : Graphics, x : Int, y : Int) : Void {
    }

    public function new() {
        super();
    }
}

