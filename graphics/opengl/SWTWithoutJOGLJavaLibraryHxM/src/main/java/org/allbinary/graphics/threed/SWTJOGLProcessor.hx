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
package org.allbinary.graphics.threed;

import javax.microedition.lcdui.Font;
import javax.microedition.midlet.MIDlet;

//SWTWithoutJOGL
#if cpp
@:cppFileCode('#include <mutex>')
#end
@:allow(org.allbinary.graphics.threed) class SWTJOGLProcessor implements Runnable {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new SWTJOGLProcessor();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : SWTJOGLProcessor;
    private static function get_instance() : SWTJOGLProcessor { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : SWTJOGLProcessor
    #else
    private static final instance : SWTJOGLProcessor = new SWTJOGLProcessor()
    #end
    ;
    public static function getInstance() : SWTJOGLProcessor {
        return SWTJOGLProcessor.instance;
    }

    public var glHolder : GLHolder = new SWTJOGLProcessor_Anon_glHolder_1();
    public function init(display : Any, comp : Any) : Void {
    }

    public function isHolderCreated() : Bool {
        return glHolder.isCreated;
    }

    public function setRenderer(renderer : Any) : Void {
    }

    public function isJOGL() : Bool {
        return false;
    }

    public function createSurface() : Void {
    }

    public function onSurfaceCreated() : Void {
    }

    public function onSurfaceChangedForEvent(event : Any) : Void {
    }

    public function onSurfaceChanged() : Void {
    }

    public function onSurfaceChangedWH(width : Int, height : Int) : Void {
    }

    public function addListener() : Void {
    }

    public function addListeners(midlet : MIDlet) : Void {
    }

    public function run() : Void {
    }

    public function clear() : Void {
    }

    public function setCustom(width : Int, height : Int, ratio : Float) : Void {
    }

    public function setRatioProcessor(ratioProcessor : RatioProcessor) : Void {
    }

    public function charWidth(font : Font, ch : Int) : Int {
        throw new jre.lang.JavaException();
    }

    public function charsWidth(font : Font, ch : haxe.ds.Vector<Int>, offset : Int, length : Int) : Int {
        throw new jre.lang.JavaException();
    }

    public function stringWidth(font : Font, str : String) : Int {
        throw new jre.lang.JavaException();
    }

    public function substringWidth(font : Font, str : String, offset : Int, len : Int) : Int {
        throw new jre.lang.JavaException();
    }

    public function new() {
    }
}

