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
package org.allbinary.game.graphics.hud;

import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class HudGraphicsPosition {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_HUD_GRAPHICS_POSITION = new HudGraphicsPosition(PointFactory.getInstance().ZERO_ZERO, 9);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_HUD_GRAPHICS_POSITION : HudGraphicsPosition;
    private static function get_NULL_HUD_GRAPHICS_POSITION() : HudGraphicsPosition { ensureJavaStaticFields(); return jvalue_NULL_HUD_GRAPHICS_POSITION; }
    public static var NULL_HUD_GRAPHICS_POSITION(get, never) : HudGraphicsPosition
    #else
    public static final NULL_HUD_GRAPHICS_POSITION : HudGraphicsPosition = new HudGraphicsPosition(PointFactory.getInstance().ZERO_ZERO, 9)
    #end
    ;
    private var anchor : Int = 0;
    private var point : GPoint = PointFactory.getInstance().ZERO_ZERO;
    public function new(point : GPoint, anchor : Int) {
        this.setAnchor(anchor);
        this.setPoint(point);
    }

    public function getAnchor() : Int {
        return this.anchor;
    }

    private function setAnchor(anchor : Int) : Void {
        this.anchor = anchor;
    }

    public function getPoint() : GPoint {
        return this.point;
    }

    public function setPoint(point : GPoint) : Void {
        this.point = point;
    }

}

