/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
package org.allbinary.media.audio.music;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class MusicStrings {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new MusicStrings();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : MusicStrings;
    private static function get_instance() : MusicStrings { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : MusicStrings
    #else
    private static final instance : MusicStrings = new MusicStrings()
    #end
    ;
    public static function getInstance() : MusicStrings {
        return MusicStrings.instance;
    }

    public final SONG_EXTRA : String = "SONG";
    public final LEFT_VOLUME : String = "LEFT_VOLUME";
    public final RIGHT_VOLUME : String = "RIGHT_VOLUME";
    public function new() {
    }
}

