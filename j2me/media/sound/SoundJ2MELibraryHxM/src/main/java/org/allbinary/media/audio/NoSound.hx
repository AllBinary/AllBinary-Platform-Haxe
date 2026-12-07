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
package org.allbinary.media.audio;

import org.allbinary.logic.string.StringUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class NoSound extends Sound {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new NoSound();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public static function getInstance() : NoSound {
        return NoSound.instance;
    }

    #if cpp
    private static var jvalue_instance : NoSound;
    private static function get_instance() : NoSound { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : NoSound
    #else
    private static final instance : NoSound = new NoSound()
    #end
    ;
    public function new() {
        super(StringUtil.getInstance().EMPTY_STRING);
        this.setPlayerP(NoPlayer.NO_PLAYER);
    }

}

