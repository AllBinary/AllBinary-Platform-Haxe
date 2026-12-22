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
package org.allbinary.android;

import android.graphics.Canvas;
import android.media.MediaPlayer;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class NullAndroidCanvas {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_CANVAS = new Canvas();
            jvalue_NULL_MEDIA_PLAYER = new MediaPlayer();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_CANVAS : Canvas;
    private static function get_NULL_CANVAS() : Canvas { ensureJavaStaticFields(); return jvalue_NULL_CANVAS; }
    public static var NULL_CANVAS(get, never) : Canvas
    #else
    public static final NULL_CANVAS : Canvas = new Canvas()
    #end
    ;
    #if cpp
    private static var jvalue_NULL_MEDIA_PLAYER : MediaPlayer;
    private static function get_NULL_MEDIA_PLAYER() : MediaPlayer { ensureJavaStaticFields(); return jvalue_NULL_MEDIA_PLAYER; }
    public static var NULL_MEDIA_PLAYER(get, never) : MediaPlayer
    #else
    public static final NULL_MEDIA_PLAYER : MediaPlayer = new MediaPlayer()
    #end
    ;
    public function new() {
    }
}

