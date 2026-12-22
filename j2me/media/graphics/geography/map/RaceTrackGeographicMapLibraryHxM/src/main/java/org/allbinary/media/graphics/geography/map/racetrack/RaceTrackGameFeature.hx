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
package org.allbinary.media.graphics.geography.map.racetrack;

import org.allbinary.game.configuration.feature.GameFeature;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class RaceTrackGameFeature extends GameFeature {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_MINI_MAP = new RaceTrackGameFeature("Mini Map");
            jvalue_AUTO_FINISH_AI = new RaceTrackGameFeature("Auto Finish AI");
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_MINI_MAP : GameFeature;
    private static function get_MINI_MAP() : GameFeature { ensureJavaStaticFields(); return jvalue_MINI_MAP; }
    public static var MINI_MAP(get, never) : GameFeature
    #else
    public static final MINI_MAP : GameFeature = new RaceTrackGameFeature("Mini Map")
    #end
    ;
    #if cpp
    private static var jvalue_AUTO_FINISH_AI : GameFeature;
    private static function get_AUTO_FINISH_AI() : GameFeature { ensureJavaStaticFields(); return jvalue_AUTO_FINISH_AI; }
    public static var AUTO_FINISH_AI(get, never) : GameFeature
    #else
    public static final AUTO_FINISH_AI : GameFeature = new RaceTrackGameFeature("Auto Finish AI")
    #end
    ;
    public function new(name : String) {
        super(name);
    }

}

