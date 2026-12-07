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
package org.allbinary.game.physics.velocity;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class VelocityProperties extends BasicVelocityProperties implements VelocityInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_VELOCITY_PROPERTIES = new VelocityProperties(0, 0);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_VELOCITY_PROPERTIES : VelocityProperties;
    private static function get_NULL_VELOCITY_PROPERTIES() : VelocityProperties { ensureJavaStaticFields(); return jvalue_NULL_VELOCITY_PROPERTIES; }
    public static var NULL_VELOCITY_PROPERTIES(get, never) : VelocityProperties
    #else
    public static final NULL_VELOCITY_PROPERTIES : VelocityProperties = new VelocityProperties(0, 0)
    #end
    ;
    private var maxForwardVelocity : Int = 0;
    private var maxReverseVelocity : Int = 0;
    public function new(maxForwardVelocity : Int, maxReverseVelocity : Int) {
        super();
        this.setMaxForwardVelocity(maxForwardVelocity);
        this.setMaxReverseVelocity(maxReverseVelocity);
    }

    public function getMaxForwardVelocity() : Int {
        return this.maxForwardVelocity;
    }

    public function setMaxForwardVelocity(maxForwardVelocity : Int) : Void {
        this.maxForwardVelocity = maxForwardVelocity;
    }

    public function getMaxReverseVelocity() : Int {
        return this.maxReverseVelocity;
    }

    public function setMaxReverseVelocity(maxReverseVelocity : Int) : Void {
        this.maxReverseVelocity = maxReverseVelocity;
    }

    public function limitMaxXYForwardVelocity() : Void {
        this.limitMaxXYVelocity(this.getMaxForwardVelocity());
    }

    public function limitMaxXYReverseVelocity() : Void {
        this.limitMaxXYVelocity(this.getMaxReverseVelocity());
    }

    public function limitMaxYForwardVelocity() : Void {
        this.limitMaxYVelocity(this.getMaxForwardVelocity());
    }

    public function limitMaxYReverseVelocity() : Void {
        this.limitMaxYVelocity(this.getMaxReverseVelocity());
    }

    public function limitMaxXForwardVelocity() : Void {
        this.limitMaxXVelocity(this.getMaxForwardVelocity());
    }

    public function limitMaxXReverseVelocity() : Void {
        this.limitMaxXVelocity(this.getMaxReverseVelocity());
    }

    public function isOverXYMaxForwardVelocity() : Bool {
        return this.isOverXYMaxVelocity(this.getMaxForwardVelocity());
    }

    public function isOverXYMaxReverseVelocity() : Bool {
        return this.isOverXYMaxVelocity(this.getMaxReverseVelocity());
    }

    public function limitXYToForwardAndReverseMaxVelocity() : Void {
        this.limitMaxXYForwardVelocity();
        this.limitMaxXYReverseVelocity();
    }

    public function limitMaxXYVelocity(maxVelocity : Int) : Void {
        this.limitMaxXVelocity(maxVelocity);
        this.limitMaxYVelocity(maxVelocity);
    }

    public function limitMaxPositiveYVelocity(maxVelocity : Int) : Void {
        if (this.velocityYBasicDecimal.getUnscaled() > maxVelocity) {
            this.velocityYBasicDecimal.setint(maxVelocity);
        }
    }

    public function limitMaxNegativeYVelocity(maxVelocity : Int) : Void {
        if (this.velocityYBasicDecimal.getUnscaled() < -maxVelocity) {
            this.velocityYBasicDecimal.setint(-maxVelocity);
        }
    }

    public function limitMaxYVelocity(maxVelocity : Int) : Void {
        this.limitMaxPositiveYVelocity(maxVelocity);
        this.limitMaxNegativeYVelocity(maxVelocity);
    }

    public function limitMaxXVelocity(maxVelocity : Int) : Void {
        if (this.velocityXBasicDecimal.getUnscaled() > maxVelocity) {
            this.velocityXBasicDecimal.setint(maxVelocity);
        }
        if (this.velocityXBasicDecimal.getUnscaled() < -maxVelocity) {
            this.velocityXBasicDecimal.setint(-maxVelocity);
        }
    }

    public function isOverXYMaxVelocity(maxVelocity : Int) : Bool {
        if (this.velocityXBasicDecimal.getUnscaled() > maxVelocity) {
            return true;
        }
        if (this.velocityXBasicDecimal.getUnscaled() < -maxVelocity) {
            return true;
        }
        if (this.velocityYBasicDecimal.getUnscaled() > maxVelocity) {
            return true;
        }
        if (this.velocityYBasicDecimal.getUnscaled() < -maxVelocity) {
            return true;
        }
        return false;
    }

    public override function setVelocityi(magnitude : haxe.Int64, angle : Int, otherAngle : Int) : Void {
        super.setVelocityi(magnitude, angle, otherAngle);
        this.limitXYToForwardAndReverseMaxVelocity();
    }

    public override function addVelocityi(magnitude : haxe.Int64, angle : Int, otherAngle : Int) : Void {
        super.addVelocityi(magnitude, angle, otherAngle);
        this.limitXYToForwardAndReverseMaxVelocity();
    }

}

