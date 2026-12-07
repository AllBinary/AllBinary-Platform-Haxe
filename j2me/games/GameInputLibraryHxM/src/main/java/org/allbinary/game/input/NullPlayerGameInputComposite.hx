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
package org.allbinary.game.input;

import org.allbinary.layer.AllBinaryLayerManager;
import org.allbinary.logic.string.StringUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class NullPlayerGameInputComposite implements PlayerGameInputCompositeInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_PLAYER_GAME_INPUT_COMPOSITE = new NullPlayerGameInputComposite();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_PLAYER_GAME_INPUT_COMPOSITE : NullPlayerGameInputComposite;
    private static function get_NULL_PLAYER_GAME_INPUT_COMPOSITE() : NullPlayerGameInputComposite { ensureJavaStaticFields(); return jvalue_NULL_PLAYER_GAME_INPUT_COMPOSITE; }
    public static var NULL_PLAYER_GAME_INPUT_COMPOSITE(get, never) : NullPlayerGameInputComposite
    #else
    public static final NULL_PLAYER_GAME_INPUT_COMPOSITE : NullPlayerGameInputComposite = new NullPlayerGameInputComposite()
    #end
    ;
    public function getName() : String {
        return StringUtil.getInstance().EMPTY_STRING;
    }

    // throws Exception
    public function processInput(layerManager : AllBinaryLayerManager) : Void {
    }

    public function initInputProcessors() : Void {
    }

    public function getPlayerGameInput() : PlayerGameInput {
        return NoPlayerGameInput.getInstance();
    }

    public function new() {
    }
}

