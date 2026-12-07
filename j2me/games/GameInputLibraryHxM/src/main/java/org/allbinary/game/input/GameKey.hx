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
package org.allbinary.game.input;

import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GameKey extends Input {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_GAME_KEY = new GameKey(-1, StringUtil.getInstance().NULL_STRING);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_GAME_KEY : GameKey;
    private static function get_NULL_GAME_KEY() : GameKey { ensureJavaStaticFields(); return jvalue_NULL_GAME_KEY; }
    public static var NULL_GAME_KEY(get, never) : GameKey
    #else
    public static final NULL_GAME_KEY : GameKey = new GameKey(-1, StringUtil.getInstance().NULL_STRING)
    #end
    ;
    public function new(key : Int, name : String) {
        super(key, name);
    }

    public override function toString() : String {
        return Std.string(new StringMaker().append("GameKey ").append(super.toString()));
    }

}

