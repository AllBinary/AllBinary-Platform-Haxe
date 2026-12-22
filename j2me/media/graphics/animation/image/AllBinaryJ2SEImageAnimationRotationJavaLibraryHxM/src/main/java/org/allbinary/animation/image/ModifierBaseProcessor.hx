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
package org.allbinary.animation.image;

import javax.microedition.lcdui.Image;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.media.image.ImageModifierUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ModifierBaseProcessor {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ModifierBaseProcessor();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ModifierBaseProcessor;
    private static function get_instance() : ModifierBaseProcessor { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ModifierBaseProcessor
    #else
    private static final instance : ModifierBaseProcessor = new ModifierBaseProcessor()
    #end
    ;
    public static function getInstance() : ModifierBaseProcessor {
        return ModifierBaseProcessor.instance;
    }

    public function updateColor(imageModifierUtil : ImageModifierUtil, originalImage : Image, imageToShow : Image, index : Int, basicColor : BasicColor) : Void {
    }

    public function updateAlpha(imageModifierUtil : ImageModifierUtil, originalImage : Image, imageToShow : Image, index : Int, alpha : Int) : Void {
    }

    public function new() {
    }
}

