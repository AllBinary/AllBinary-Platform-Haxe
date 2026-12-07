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
package org.allbinary.media.audio;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class SoundStrings {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new SoundStrings();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : SoundStrings;
    private static function get_instance() : SoundStrings { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : SoundStrings
    #else
    private static final instance : SoundStrings = new SoundStrings()
    #end
    ;
    public static function getInstance() : SoundStrings {
        return SoundStrings.instance;
    }

    public final STOP_ALL : String = "stopAll";
    public final CLOSE_ALL : String = "closeAll";
    public final SOUND : String = " Sound: ";
    public final INIT_SOUND : String = "Initializing Sound: ";
    public final STOPPING_SOUND : String = "Stopping Sound: ";
    public final CLOSING_SOUND : String = "Closing Sound: ";
    public function new() {
    }
}

