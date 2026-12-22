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
package org.allbinary.game.terrain;

import org.allbinary.math.Angle;
import org.allbinary.math.AngleFactory;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class BasicTerrainInfo {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_BASIC_TERRAIN_INFO = new BasicTerrainInfo(AngleFactory.getInstance().NOT_ANGLE);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_BASIC_TERRAIN_INFO : BasicTerrainInfo;
    private static function get_NULL_BASIC_TERRAIN_INFO() : BasicTerrainInfo { ensureJavaStaticFields(); return jvalue_NULL_BASIC_TERRAIN_INFO; }
    public static var NULL_BASIC_TERRAIN_INFO(get, never) : BasicTerrainInfo
    #else
    public static final NULL_BASIC_TERRAIN_INFO : BasicTerrainInfo = new BasicTerrainInfo(AngleFactory.getInstance().NOT_ANGLE)
    #end
    ;
    private var angle : Angle;
    public function new(angle : Angle) {
        this.angle = angle;
    }

    public function getAngle() : Angle {
        return this.angle;
    }

    public function setAngle(angle : Angle) : Void {
        this.angle = angle;
    }

}

