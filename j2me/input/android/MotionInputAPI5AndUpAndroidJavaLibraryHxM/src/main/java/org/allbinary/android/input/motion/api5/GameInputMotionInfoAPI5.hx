/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2009 AllBinary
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
package org.allbinary.android.input.motion.api5;

import org.allbinary.android.input.motion.GameInputMotionInfo;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GameInputMotionInfoAPI5 extends GameInputMotionInfo {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GameInputMotionInfoAPI5();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GameInputMotionInfoAPI5;
    private static function get_instance() : GameInputMotionInfoAPI5 { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GameInputMotionInfoAPI5
    #else
    private static final instance : GameInputMotionInfoAPI5 = new GameInputMotionInfoAPI5()
    #end
    ;
    public static function getInstance() : GameInputMotionInfoAPI5 {
        return GameInputMotionInfoAPI5.instance;
    }

    public function new() {
        super(Integer.MAX_VALUE, 10);
    }

}

