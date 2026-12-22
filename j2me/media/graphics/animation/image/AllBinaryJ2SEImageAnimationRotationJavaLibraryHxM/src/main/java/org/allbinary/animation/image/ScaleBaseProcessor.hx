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

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ScaleBaseProcessor {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ScaleBaseProcessor();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ScaleBaseProcessor;
    private static function get_instance() : ScaleBaseProcessor { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ScaleBaseProcessor
    #else
    private static final instance : ScaleBaseProcessor = new ScaleBaseProcessor()
    #end
    ;
    public static function getInstance() : ScaleBaseProcessor {
        return ScaleBaseProcessor.instance;
    }

    public function update(originalImage : Image, originalImageArray : haxe.ds.Vector<Image>, imageToShowArray : haxe.ds.Vector<Image>, index : Int, scaleX : Float, scaleY : Float, maxScaleX : Float, maxScaleY : Float) : Void {
    }

    public function new() {
    }
}

