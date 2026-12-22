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
package org.allbinary.game.ag.ai.scroller;

import javax.microedition.lcdui.Canvas;
import org.allbinary.game.ai.BasicAI;
import org.allbinary.game.input.GameInput;
import org.allbinary.game.physics.velocity.BasicVelocityProperties;
import org.allbinary.game.physics.velocity.VelocityInterfaceCompositeInterface;
import org.allbinary.layer.AllBinaryLayer;
import org.allbinary.logic.math.MathUtil;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.util.ABHashtable;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class BasePatrolAI extends BasicAI {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_MAX_DISTANCE = SmallIntegerSingletonFactory.getInstance().getAt(2);
            jvalue_DIRECTION_ARRAY = SmallIntegerSingletonFactory.getInstance().getAt(3);
            jvalue_FIRING_DISTANCE = SmallIntegerSingletonFactory.getInstance().getAt(4);
            jvalue_SPEED = SmallIntegerSingletonFactory.getInstance().getAt(5);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_MAX_DISTANCE : Null<Int>;
    private static function get_MAX_DISTANCE() : Null<Int> { ensureJavaStaticFields(); return jvalue_MAX_DISTANCE; }
    public static var MAX_DISTANCE(get, never) : Null<Int>
    #else
    public static final MAX_DISTANCE : Null<Int> = SmallIntegerSingletonFactory.getInstance().getAt(2)
    #end
    ;
    #if cpp
    private static var jvalue_DIRECTION_ARRAY : Null<Int>;
    private static function get_DIRECTION_ARRAY() : Null<Int> { ensureJavaStaticFields(); return jvalue_DIRECTION_ARRAY; }
    public static var DIRECTION_ARRAY(get, never) : Null<Int>
    #else
    public static final DIRECTION_ARRAY : Null<Int> = SmallIntegerSingletonFactory.getInstance().getAt(3)
    #end
    ;
    #if cpp
    private static var jvalue_FIRING_DISTANCE : Null<Int>;
    private static function get_FIRING_DISTANCE() : Null<Int> { ensureJavaStaticFields(); return jvalue_FIRING_DISTANCE; }
    public static var FIRING_DISTANCE(get, never) : Null<Int>
    #else
    public static final FIRING_DISTANCE : Null<Int> = SmallIntegerSingletonFactory.getInstance().getAt(4)
    #end
    ;
    #if cpp
    private static var jvalue_SPEED : Null<Int>;
    private static function get_SPEED() : Null<Int> { ensureJavaStaticFields(); return jvalue_SPEED; }
    private static function set_SPEED(v : Null<Int>) : Null<Int> { ensureJavaStaticFields(); return jvalue_SPEED = v; }
    public static var SPEED(get, set) : Null<Int>
    #else
    public static var SPEED : Null<Int> = SmallIntegerSingletonFactory.getInstance().getAt(5)
    #end
    ;
    public var maxDistance : Null<Int>;
    public var currentDistance : Int;
    public var xTotalDistance : Int = 0;
    public var lastKeyDirection : Int;
    public var keyDirection : Int;
    public function new(hashtable : ABHashtable<Any, Any>, ownerLayerInterface : AllBinaryLayer, gameInput : GameInput) {
        super(ownerLayerInterface, gameInput);
        this.lastKeyDirection = Canvas.RIGHT;
        this.keyDirection = Canvas.RIGHT;
        this.maxDistance = (cast hashtable.get(BasePatrolAI.MAX_DISTANCE) : Null<Int>);
        this.currentDistance = jre.lang.JavaNumber.toInt(this.maxDistance);
    }

    public function update() : Void {
        this.updateTotalDistance();
        this.changeDirectionIfReachedPacingAreaMax();
    }

    private function updateTotalDistance() : Void {
        final velocityInterfaceCompositeInterface : VelocityInterfaceCompositeInterface = (cast this.getOwnerLayerInterface() : VelocityInterfaceCompositeInterface);
        final velocityProperties : BasicVelocityProperties = velocityInterfaceCompositeInterface.getVelocityProperties();
        this.xTotalDistance += velocityProperties.getVelocityXBasicDecimalP().getScaled();
    }

    private function changeDirectionIfReachedPacingAreaMax() : Void {
        final mathUtil : MathUtil = MathUtil.getInstance();
        final totalDistance : Int = mathUtil.abs(this.xTotalDistance);
        if (totalDistance > this.currentDistance) {
            this.nextDirection();
        }
    }

    public function nextDirection() : Void {
        if (this.lastKeyDirection == Canvas.LEFT) {
            this.keyDirection = Canvas.RIGHT;
            this.lastKeyDirection = this.keyDirection;
            this.xTotalDistance = 0;
        } else if (this.lastKeyDirection == Canvas.RIGHT) {
            this.keyDirection = Canvas.LEFT;
            this.lastKeyDirection = this.keyDirection;
            this.xTotalDistance = 0;
        }
    }

    public function disable() : Void {
    }

}

