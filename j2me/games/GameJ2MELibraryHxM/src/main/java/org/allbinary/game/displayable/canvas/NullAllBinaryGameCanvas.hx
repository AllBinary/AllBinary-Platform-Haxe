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
package org.allbinary.game.displayable.canvas;

import javax.microedition.lcdui.Command;
import javax.microedition.lcdui.CommandListener;
import org.allbinary.game.layer.AllBinaryGameLayerManager;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class NullAllBinaryGameCanvas implements AllBinaryGameCanvasInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_ALLBINARY_GAME_CANVAS = new NullAllBinaryGameCanvas();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_ALLBINARY_GAME_CANVAS : NullAllBinaryGameCanvas;
    private static function get_NULL_ALLBINARY_GAME_CANVAS() : NullAllBinaryGameCanvas { ensureJavaStaticFields(); return jvalue_NULL_ALLBINARY_GAME_CANVAS; }
    public static var NULL_ALLBINARY_GAME_CANVAS(get, never) : NullAllBinaryGameCanvas
    #else
    public static final NULL_ALLBINARY_GAME_CANVAS : NullAllBinaryGameCanvas = new NullAllBinaryGameCanvas()
    #end
    ;
    public function getLayerManager() : AllBinaryGameLayerManager {
        throw new jre.lang.JavaException();
    }

    public function addCommand(cmd : Command) : Void {
        throw new jre.lang.JavaException();
    }

    public function getHeight() : Int {
        throw new jre.lang.JavaException();
    }

    public function getWidth() : Int {
        throw new jre.lang.JavaException();
    }

    public function removeCommand(cmd : Command) : Void {
        throw new jre.lang.JavaException();
    }

    public function setCommandListener(l : CommandListener) : Void {
        throw new jre.lang.JavaException();
    }

    public function new() {
    }
}

