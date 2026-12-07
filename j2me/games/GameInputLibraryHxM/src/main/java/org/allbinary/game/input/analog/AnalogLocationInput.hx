// Generated Code Do Not Modify
package org.allbinary.game.input.analog;

import org.allbinary.graphics.CustomGPoint;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class AnalogLocationInput {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_ANALOG_LOCATION_INPUT = new AnalogLocationInput(-1);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_ANALOG_LOCATION_INPUT : AnalogLocationInput;
    private static function get_NULL_ANALOG_LOCATION_INPUT() : AnalogLocationInput { ensureJavaStaticFields(); return jvalue_NULL_ANALOG_LOCATION_INPUT; }
    public static var NULL_ANALOG_LOCATION_INPUT(get, never) : AnalogLocationInput
    #else
    public static final NULL_ANALOG_LOCATION_INPUT : AnalogLocationInput = new AnalogLocationInput(-1)
    #end
    ;
    private final playerId : Int;
    private final customGPoint : CustomGPoint;
    private var rz : Int = 0;
    private var rightTrigger : Int = 0;
    private var leftTrigger : Int = 0;
    public function new(playerId : Int) {
        this.playerId = playerId;
        this.customGPoint = new CustomGPoint(0, 0, 0);
    }

    public function getPlayerId() : Int {
        return this.playerId;
    }

    public function getCustomGPoint() : CustomGPoint {
        return this.customGPoint;
    }

    public function getRz() : Int {
        return this.rz;
    }

    public function setRz(rz : Int) : Void {
        this.rz = rz;
    }

    public function getRightTrigger() : Int {
        return this.rightTrigger;
    }

    public function setRightTrigger(rightTrigger : Int) : Void {
        this.rightTrigger = rightTrigger;
    }

    public function getLeftTrigger() : Int {
        return this.leftTrigger;
    }

    public function setLeftTrigger(leftTrigger : Int) : Void {
        this.leftTrigger = leftTrigger;
    }

}

