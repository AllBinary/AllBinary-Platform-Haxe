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


#if cpp
@:cppFileCode('#include <mutex>')
#end
class GameInfoData {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GameInfoData();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GameInfoData;
    private static function get_instance() : GameInfoData { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GameInfoData
    #else
    private static final instance : GameInfoData = new GameInfoData()
    #end
    ;
    public static function getInstance() : GameInfoData {
        return GameInfoData.instance;
    }

    public function new() {
    }

    public final GAME_TYPE : String = "GAME_TYPE";
    public final GAME_MODE : String = "GAME_MODE";
    public final PLAYER_TYPE : String = "PLAYER_TYPE";
    public final HIGHEST_LEVEL : String = "HIGHEST_LEVEL";
    public final CURRENT_LEVEL : String = "CURRENT_LEVEL";
    public final SOFTWARE_INFORMATION : String = "SOFTWARE_INFORMATION";
}

