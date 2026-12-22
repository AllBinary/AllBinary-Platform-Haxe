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
class SetColorProcessor extends ModifierBaseProcessor {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instanceC = new SetColorProcessor();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instanceC : SetColorProcessor;
    private static function get_instanceC() : SetColorProcessor { ensureJavaStaticFields(); return jvalue_instanceC; }
    private static var instanceC(get, never) : SetColorProcessor
    #else
    private static final instanceC : SetColorProcessor = new SetColorProcessor()
    #end
    ;
    public static function getInstance() : SetColorProcessor {
        return SetColorProcessor.instanceC;
    }

    public override function updateColor(imageModifierUtil : ImageModifierUtil, originalImage : Image, imageToShow : Image, index : Int, basicColor : BasicColor) : Void {
        imageModifierUtil.setColor(originalImage, imageToShow, index, basicColor);
    }

    public function new() {
        super();
    }
}

