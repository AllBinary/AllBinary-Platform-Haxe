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
package org.allbinary.game.multiplayer.layer;

import org.allbinary.logic.string.StringUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class MultiplayerBehavior {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_MULTIPLAYER_BEHAVIOR = new MultiplayerBehavior(StringUtil.getInstance().EMPTY_STRING);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_MULTIPLAYER_BEHAVIOR : MultiplayerBehavior;
    private static function get_NULL_MULTIPLAYER_BEHAVIOR() : MultiplayerBehavior { ensureJavaStaticFields(); return jvalue_NULL_MULTIPLAYER_BEHAVIOR; }
    public static var NULL_MULTIPLAYER_BEHAVIOR(get, never) : MultiplayerBehavior
    #else
    public static final NULL_MULTIPLAYER_BEHAVIOR : MultiplayerBehavior = new MultiplayerBehavior(StringUtil.getInstance().EMPTY_STRING)
    #end
    ;
    public function new(username : String) {
    }

    public function startTick() : Void {
    }

    public function endTick() : Void {
    }

    public function getApproximateElapsed() : haxe.Int64 {
        return 0;
    }

}

