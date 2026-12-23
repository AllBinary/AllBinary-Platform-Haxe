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
package org.allbinary.game.combat.weapon;

import org.allbinary.logic.communication.log.PreLogUtil;
import org.allbinary.logic.math.BasicDecimal;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.string.CommonSeps;
import org.allbinary.string.CommonStrings;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class WeaponProperties extends SimpleWeaponProperties {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_WEAPON_PROPERTIES = new WeaponProperties(haxe.Int64.ofInt(0), haxe.Int64.ofInt(0), haxe.Int64.ofInt(0), 0, 0);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_WEAPON_PROPERTIES : WeaponProperties;
    private static function get_NULL_WEAPON_PROPERTIES() : WeaponProperties { ensureJavaStaticFields(); return jvalue_NULL_WEAPON_PROPERTIES; }
    public static var NULL_WEAPON_PROPERTIES(get, never) : WeaponProperties
    #else
    public static final NULL_WEAPON_PROPERTIES : WeaponProperties = new WeaponProperties(haxe.Int64.ofInt(0), haxe.Int64.ofInt(0), haxe.Int64.ofInt(0), 0, 0)
    #end
    ;
    private var reloadTime : haxe.Int64 = haxe.Int64.ofInt(0);
    private var targetingTime : haxe.Int64 = haxe.Int64.ofInt(0);
    private var speed : BasicDecimal;
    private static var messageSent : Bool = false;
    private final MAX : haxe.Int64 = haxe.Int64.ofInt(10240);
    @:jshort private final ZERO : Int = 0;
    public function new(reloadTime : haxe.Int64, targetingTime : haxe.Int64, speed : haxe.Int64, damage : Int, dissipation : Int) {
        super();
        this.speed = BasicDecimal.ZERO_BIGDECIMAL;
        if (speed < this.MAX && speed != haxe.Int64.ofInt(0) && !WeaponProperties.messageSent) {
            final MESSAGE : String = "Danger Danger Danger: Speed probably to slow if using 1 degree calculations as velocity for a single axis could be below 1024: ";
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            PreLogUtil.put(Std.string(new StringMaker().append(MESSAGE).appendlong(speed)), this, commonStrings.CONSTRUCTOR);
            WeaponProperties.messageSent = true;
        }
        this.setReloadTime(reloadTime);
        this.setTargetingTime(targetingTime);
        this.setDamage(damage);
        this.setDissipation(dissipation);
        this.setSpeed(new BasicDecimal(speed));
        if (dissipation != this.ZERO) {
            final unscaledDamage : haxe.Int64 = this.speed.getUnscaled() * damage;
            final scaledDissipation : Int = dissipation * this.speed.getScaledFactorValue();
            final value : haxe.Int64 = (jre.lang.JavaMath.ldiv(unscaledDamage, haxe.Int64.ofInt(scaledDissipation)));
            this.setRange(Std.int(((value * 9)).low / 10));
        }
    }

    private function setReloadTime(reloadTime : haxe.Int64) : Void {
        this.reloadTime = reloadTime;
    }

    public function getReloadTime() : haxe.Int64 {
        return this.reloadTime;
    }

    private function setTargetingTime(targetingTime : haxe.Int64) : Void {
        this.targetingTime = targetingTime;
    }

    public function getTargetingTime() : haxe.Int64 {
        return this.targetingTime;
    }

    public function getSpeed() : BasicDecimal {
        return this.speed;
    }

    public function setSpeed(speed : BasicDecimal) : Void {
        this.speed = speed;
    }

    public function getDamageI(range : Int) : Int {
        return jre.lang.JavaNumber.toInt(this.getDamage() - (jre.lang.JavaNumber.divide((this.getDissipation() * range), this.speed.getScaled())));
    }

    private static final DAMAGE : String = "Damage: ";
    private static final RANGE : String = "Range: ";
    private static final RELOAD : String = "Reload: ";
    public function toStringArray() : haxe.ds.Vector<String> {
        var index : Int = 0;
        final stringArray : haxe.ds.Vector<String> = haxe.ds.Vector.fromArrayCopy([for (index in 0...3) null]);
        final stringBuffer : StringMaker = new StringMaker();
        { var jta_N67578 = stringArray; var jti_N67578 : Int = index++; jta_N67578[jti_N67578] = Std.string(stringBuffer.append(WeaponProperties.DAMAGE).appendint(jre.lang.JavaNumber.toInt(this.getDamage()))); };
        stringBuffer.delete(0, stringBuffer.length());
        { var jta_N67720 = stringArray; var jti_N67720 : Int = index++; jta_N67720[jti_N67720] = Std.string(stringBuffer.append(WeaponProperties.RANGE).appendint(jre.lang.JavaNumber.toInt(this.getRange()))); };
        stringBuffer.delete(0, stringBuffer.length());
        { var jta_N67866 = stringArray; var jti_N67866 : Int = index++; jta_N67866[jti_N67866] = Std.string(stringBuffer.append(WeaponProperties.RELOAD).appendlong(this.getReloadTime())); };
        return stringArray;
    }

    public function toString() : String {
        final stringBuffer : StringMaker = new StringMaker();
        stringBuffer.append(WeaponProperties.DAMAGE).appendint(jre.lang.JavaNumber.toInt(this.getDamage()));
        stringBuffer.append(CommonSeps.getInstance().SPACE);
        stringBuffer.append(WeaponProperties.RANGE).appendint(jre.lang.JavaNumber.toInt(this.getRange()));
        stringBuffer.append(CommonSeps.getInstance().SPACE);
        stringBuffer.append(WeaponProperties.RELOAD).appendlong(this.getReloadTime());
        return Std.string(stringBuffer);
    }

}

