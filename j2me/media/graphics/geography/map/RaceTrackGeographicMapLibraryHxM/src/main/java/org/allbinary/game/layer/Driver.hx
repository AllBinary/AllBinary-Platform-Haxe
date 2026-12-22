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
package org.allbinary.game.layer;

import org.allbinary.logic.math.SmallIntegerSingletonFactory;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class Driver {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_DRIVER = new Driver(SmallIntegerSingletonFactory.getInstance().getAt(0), SmallIntegerSingletonFactory.getInstance().getAt(0), new Aggression(SmallIntegerSingletonFactory.getInstance().getAt(0), SmallIntegerSingletonFactory.getInstance().getAt(0), SmallIntegerSingletonFactory.getInstance().getAt(0)));
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_DRIVER : Driver;
    private static function get_NULL_DRIVER() : Driver { ensureJavaStaticFields(); return jvalue_NULL_DRIVER; }
    public static var NULL_DRIVER(get, never) : Driver
    #else
    public static final NULL_DRIVER : Driver = new Driver(SmallIntegerSingletonFactory.getInstance().getAt(0), SmallIntegerSingletonFactory.getInstance().getAt(0), new Aggression(SmallIntegerSingletonFactory.getInstance().getAt(0), SmallIntegerSingletonFactory.getInstance().getAt(0), SmallIntegerSingletonFactory.getInstance().getAt(0)))
    #end
    ;
    private var turnSpeed : Null<Int> = SmallIntegerSingletonFactory.getInstance().getAt(0);
    private var trackPathSelectionSkill : Null<Int> = SmallIntegerSingletonFactory.getInstance().getAt(0);
    private var aggression : Aggression;
    public function new(turnSpeed : Null<Int>, trackPathSelectionSkill : Null<Int>, aggression : Aggression) {
        this.setTurnSpeed(turnSpeed);
        this.setTrackPathSelectionSkill(trackPathSelectionSkill);
        this.aggression = aggression;
    }

    public function getTurnSpeed() : Null<Int> {
        return this.turnSpeed;
    }

    public function setTurnSpeed(turnSpeed : Null<Int>) : Void {
        this.turnSpeed = turnSpeed;
    }

    public function getTrackPathSelectionSkill() : Null<Int> {
        return this.trackPathSelectionSkill;
    }

    public function setTrackPathSelectionSkill(trackPathSelectionSkill : Null<Int>) : Void {
        this.trackPathSelectionSkill = trackPathSelectionSkill;
    }

    public function getAggression() : Aggression {
        return this.aggression;
    }

    public function setAggression(aggression : Aggression) : Void {
        this.aggression = aggression;
    }

}

