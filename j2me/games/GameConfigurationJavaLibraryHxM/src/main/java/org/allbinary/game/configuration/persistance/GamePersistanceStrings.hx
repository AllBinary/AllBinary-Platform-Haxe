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
package org.allbinary.game.configuration.persistance;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class GamePersistanceStrings {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GamePersistanceStrings();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GamePersistanceStrings;
    private static function get_instance() : GamePersistanceStrings { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GamePersistanceStrings
    #else
    private static final instance : GamePersistanceStrings = new GamePersistanceStrings()
    #end
    ;
    public static function getInstance() : GamePersistanceStrings {
        return GamePersistanceStrings.instance;
    }

    public final SAVED_GAME_RECORD_ID : String = "_SG";
    public final SAVED_GAME_CONFIGURATION_RECORD_ID : String = "_SGC";
    public final DEFAULT_INPUT_MAPPING_RECORD_ID : String = "_DIM";
    public final SAVED_INPUT_CONFIGURATION_RECORD_ID : String = "_SIC";
    public function new() {
    }
}

