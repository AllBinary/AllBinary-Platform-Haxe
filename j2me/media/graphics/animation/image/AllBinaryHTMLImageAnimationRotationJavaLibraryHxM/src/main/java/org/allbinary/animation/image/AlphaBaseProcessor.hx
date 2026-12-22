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
import org.allbinary.media.image.ImageModifierUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class AlphaBaseProcessor {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new AlphaBaseProcessor();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : AlphaBaseProcessor;
    private static function get_instance() : AlphaBaseProcessor { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : AlphaBaseProcessor
    #else
    private static final instance : AlphaBaseProcessor = new AlphaBaseProcessor()
    #end
    ;
    public static function getInstance() : AlphaBaseProcessor {
        return AlphaBaseProcessor.instance;
    }

    public function setAlpha(imageModifierUtil : ImageModifierUtil, originalImage : Image, imageToShow : Image, alpha : Int) : Void {
    }

    public function new() {
    }
}

