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
package org.allbinary.ag.weapon.media.audio;

import org.allbinary.media.audio.CompositeSound;
import org.allbinary.media.audio.Sound;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ExplosionBasicSound extends CompositeSound {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_soundInterface = new ExplosionBasicSound();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_soundInterface : Sound;
    private static function get_soundInterface() : Sound { ensureJavaStaticFields(); return jvalue_soundInterface; }
    private static function set_soundInterface(v : Sound) : Sound { ensureJavaStaticFields(); return jvalue_soundInterface = v; }
    private static var soundInterface(get, set) : Sound
    #else
    private static var soundInterface : Sound = new ExplosionBasicSound()
    #end
    ;
    public function new() {
        super("resource:/wav/explosion.wav");
    }

    public static function getInstance() : Sound {
        return ExplosionBasicSound.soundInterface;
    }

}

