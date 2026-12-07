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
package org.allbinary.game;

import org.allbinary.logic.string.StringUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GameTypeFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GameTypeFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GameTypeFactory;
    private static function get_instance() : GameTypeFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GameTypeFactory
    #else
    private static final instance : GameTypeFactory = new GameTypeFactory()
    #end
    ;
    public static function getInstance() : GameTypeFactory {
        return GameTypeFactory.instance;
    }

    public var NULL_GAME_TYPE_ARRAY : haxe.ds.Vector<GameType> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
    public var NONE : GameType = new GameType(StringUtil.getInstance().NULL_STRING);
    public var SINGLE_PLAYER : GameType = new GameType("Single Player");
    public var MULTI_PLAYER : GameType = new GameType("Multi Player");
    public var BOT : GameType = new GameType("Artificial Player");
    public function new() {
    }
}

