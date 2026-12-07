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
package org.allbinary.game.layer.special;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class SpecialGameInputFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NO_SPECIAL_GAME_INPUT = new SpecialGameInput();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NO_SPECIAL_GAME_INPUT : SpecialGameInput;
    private static function get_NO_SPECIAL_GAME_INPUT() : SpecialGameInput { ensureJavaStaticFields(); return jvalue_NO_SPECIAL_GAME_INPUT; }
    public static var NO_SPECIAL_GAME_INPUT(get, never) : SpecialGameInput
    #else
    public static final NO_SPECIAL_GAME_INPUT : SpecialGameInput = new SpecialGameInput()
    #end
    ;
    public function new() {
    }
}

