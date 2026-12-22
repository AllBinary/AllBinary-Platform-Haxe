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
package org.allbinary.game.configuration;

import org.allbinary.game.configuration.event.GameFeatureEvent;
import org.allbinary.game.configuration.event.GameFeatureEventHandler;
import org.allbinary.logic.java.bool.BooleanFactory;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GameConfiguration {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_MIN_VALUE = Integer.MIN_VALUE;
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_MIN_VALUE : Null<Int>;
    private static function get_MIN_VALUE() : Null<Int> { ensureJavaStaticFields(); return jvalue_MIN_VALUE; }
    private static var MIN_VALUE(get, never) : Null<Int>
    #else
    private static final MIN_VALUE : Null<Int> = Integer.MIN_VALUE
    #end
    ;
    private var name : String = StringUtil.getInstance().EMPTY_STRING;
    private var defaultValue : Null<Int> = SmallIntegerSingletonFactory.getInstance().getAt(0);
    private var value : Null<Int> = GameConfiguration.MIN_VALUE;
    private var minValue : Null<Int>;
    private var maxValue : Null<Int>;
    private var modifiable : Null<Bool> = BooleanFactory.getInstance().TRUE;
    public function new(name : String, defaultValue : Null<Int>, minValue : Null<Int>, maxValue : Null<Int>) {
        this.minValue = this.defaultValue;
        this.maxValue = this.defaultValue;
        this.setName(name);
        this.setDefaultValue(defaultValue);
        this.value = this.getDefaultValue();
        this.setMinValue(minValue);
        this.setMaxValue(maxValue);
        GameConfigurationSingleton.getInstance().getHashtable().put(this.getName(), this);
    }

    // throws Exception
    public function setValue(value : Null<Int>) : Void {
        if (this.value != value) {
            final oldValue : Null<Int> = this.value;
            this.value = value;
            GameFeatureEventHandler.getInstance().fireEvent(new GameFeatureEvent(this, Std.string(new StringMaker().append(this.name).append(" value: from: ").appendint(jre.lang.JavaNumber.toInt(jre.lang.JavaNumber.toInt(oldValue))).append(" to ").appendint(jre.lang.JavaNumber.toInt(jre.lang.JavaNumber.toInt(this.value))))));
        }
    }

    public function getValue() : Null<Int> {
        return this.value;
    }

    public function setMaxValue(maxValue : Null<Int>) : Void {
        this.maxValue = maxValue;
    }

    public function getMaxValue() : Null<Int> {
        return this.maxValue;
    }

    public function setMinValue(minValue : Null<Int>) : Void {
        this.minValue = minValue;
    }

    public function getMinValue() : Null<Int> {
        return this.minValue;
    }

    public function setName(name : String) : Void {
        this.name = name;
    }

    public function getName() : String {
        return this.name;
    }

    public function setDefaultValue(defaultValue : Null<Int>) : Void {
        this.defaultValue = defaultValue;
    }

    public function getDefaultValue() : Null<Int> {
        return this.defaultValue;
    }

    // throws Exception
    public function setDefault() : Void {
        this.setValue(this.getDefaultValue());
    }

    public function toString() : String {
        final stringBuffer : StringMaker = new StringMaker();
        stringBuffer.append("Name: ");
        stringBuffer.append(this.name);
        stringBuffer.append(" Min: ");
        stringBuffer.appendint(jre.lang.JavaNumber.toInt(jre.lang.JavaObject.intValue(this.getMinValue())));
        stringBuffer.append(" Max: ");
        stringBuffer.appendint(jre.lang.JavaNumber.toInt(jre.lang.JavaObject.intValue(this.getMaxValue())));
        stringBuffer.append(" Value: ");
        stringBuffer.appendint(jre.lang.JavaNumber.toInt(jre.lang.JavaObject.intValue(this.getValue())));
        stringBuffer.append(" Default: ");
        stringBuffer.appendint(jre.lang.JavaNumber.toInt(jre.lang.JavaObject.intValue(this.getDefaultValue())));
        stringBuffer.append(" Modifiable: ");
        stringBuffer.appendboolean(jre.lang.JavaObject.booleanValue(this.isModifiable()));
        return Std.string(stringBuffer);
    }

    public function setModifiable(modifiable : Null<Bool>) : Void {
        this.modifiable = modifiable;
    }

    public function isModifiable() : Null<Bool> {
        return this.modifiable;
    }

}

