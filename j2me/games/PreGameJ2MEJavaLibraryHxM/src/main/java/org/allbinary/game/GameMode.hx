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
class GameMode {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NONE = new GameMode(StringUtil.getInstance().NULL_STRING);
            jvalue_SERVER = new GameMode("Server");
            jvalue_CLIENT = new GameMode("Client");
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NONE : GameMode;
    private static function get_NONE() : GameMode { ensureJavaStaticFields(); return jvalue_NONE; }
    private static function set_NONE(v : GameMode) : GameMode { ensureJavaStaticFields(); return jvalue_NONE = v; }
    public static var NONE(get, set) : GameMode
    #else
    public static var NONE : GameMode = new GameMode(StringUtil.getInstance().NULL_STRING)
    #end
    ;
    #if cpp
    private static var jvalue_SERVER : GameMode;
    private static function get_SERVER() : GameMode { ensureJavaStaticFields(); return jvalue_SERVER; }
    private static function set_SERVER(v : GameMode) : GameMode { ensureJavaStaticFields(); return jvalue_SERVER = v; }
    public static var SERVER(get, set) : GameMode
    #else
    public static var SERVER : GameMode = new GameMode("Server")
    #end
    ;
    #if cpp
    private static var jvalue_CLIENT : GameMode;
    private static function get_CLIENT() : GameMode { ensureJavaStaticFields(); return jvalue_CLIENT; }
    private static function set_CLIENT(v : GameMode) : GameMode { ensureJavaStaticFields(); return jvalue_CLIENT = v; }
    public static var CLIENT(get, set) : GameMode
    #else
    public static var CLIENT : GameMode = new GameMode("Client")
    #end
    ;
    private var name : String = StringUtil.getInstance().EMPTY_STRING;
    public function new(name : String) {
        this.setName(name);
    }

    private function setName(name : String) : Void {
        this.name = name;
    }

    public function getName() : String {
        return this.name;
    }

    public function toString() : String {
        return this.getName();
    }

}

