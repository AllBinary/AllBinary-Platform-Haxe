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
package org.allbinary.audio;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class AudioContentTypeDataFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new AudioContentTypeDataFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : AudioContentTypeDataFactory;
    private static function get_instance() : AudioContentTypeDataFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : AudioContentTypeDataFactory
    #else
    private static final instance : AudioContentTypeDataFactory = new AudioContentTypeDataFactory()
    #end
    ;
    public static function getInstance() : AudioContentTypeDataFactory {
        return AudioContentTypeDataFactory.instance;
    }

    public final MIME_AUDIO_TONE : AudioContentTypeData = new AudioContentTypeData("audio/x-tone-seq");
    public final MIME_AUDIO_AMR : AudioContentTypeData = new AudioContentTypeData("audio/amr");
    public final MIME_AUDIO_AMR_WB : AudioContentTypeData = new AudioContentTypeData("audio/amr-wb");
    public final MIME_AUDIO_WAV : AudioContentTypeData = new AudioContentTypeData("audio/x-wav");
    public final MIME_AUDIO_MIDI : AudioContentTypeData = new AudioContentTypeData("audio/midi");
    public final MIME_AUDIO_SP_MIDI : AudioContentTypeData = new AudioContentTypeData("audio/sp-midi");
    public function new() {
    }

}

