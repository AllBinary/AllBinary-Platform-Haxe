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
package org.allbinary.graphics.displayable;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class GameTickDisplayInfoSingleton {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GameTickDisplayInfoSingleton();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GameTickDisplayInfoSingleton;
    private static function get_instance() : GameTickDisplayInfoSingleton { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GameTickDisplayInfoSingleton
    #else
    private static final instance : GameTickDisplayInfoSingleton = new GameTickDisplayInfoSingleton()
    #end
    ;
    public static function getInstance() : GameTickDisplayInfoSingleton {
        return GameTickDisplayInfoSingleton.instance;
    }

    private final displayInfoSingleton : DisplayInfoSingleton = DisplayInfoSingleton.getInstance();
    private var lastWidth : Int;
    private var lastHeight : Int;
    private var lastHalfWidth : Int;
    private var lastHalfHeight : Int;
    public function update() : Void {
        this.lastWidth = this.displayInfoSingleton.getLastWidth();
        this.lastHeight = this.displayInfoSingleton.getLastHeight();
        this.lastHalfWidth = this.displayInfoSingleton.getLastHalfWidth();
        this.lastHalfHeight = this.displayInfoSingleton.getLastHalfHeight();
    }

    public function getLastWidth() : Int {
        return this.lastWidth;
    }

    public function getLastHeight() : Int {
        return this.lastHeight;
    }

    public function getLastHalfWidth() : Int {
        return this.lastHalfWidth;
    }

    public function getLastHalfHeight() : Int {
        return this.lastHalfHeight;
    }

    public function new() {
        this.lastWidth = this.displayInfoSingleton.getLastWidth();
        this.lastHeight = this.displayInfoSingleton.getLastHeight();
        this.lastHalfWidth = this.displayInfoSingleton.getLastHalfWidth();
        this.lastHalfHeight = this.displayInfoSingleton.getLastHalfHeight();
    }
}

