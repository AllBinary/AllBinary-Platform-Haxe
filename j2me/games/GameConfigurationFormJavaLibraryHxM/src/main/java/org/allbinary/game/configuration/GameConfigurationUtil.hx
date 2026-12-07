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

import javax.microedition.lcdui.Item;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.string.CommonStrings;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GameConfigurationUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GameConfigurationUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : GameConfigurationUtil;
    private static function get_instance() : GameConfigurationUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GameConfigurationUtil
    #else
    private static final instance : GameConfigurationUtil = new GameConfigurationUtil()
    #end
    ;
    public static function getInstance() : GameConfigurationUtil {
        return GameConfigurationUtil.instance;
    }

    private final commonStrings : CommonStrings = CommonStrings.getInstance();
    // throws Exception
    public function change(gameOptionsForm : GameOptionsForm, gauge : GameConfigurationGauge) : Void {
        this.update(gauge);
        var gameConfigurationSingleton : GameConfigurationSingleton = GameConfigurationSingleton.getInstance();
        var gameConfiguration : GameConfiguration = gameConfigurationSingleton.getInstanceByName(gauge.getLabel());
        this.updateChallange(gameOptionsForm, gameConfiguration);
    }

    private final GAUGE_UPDATE : String = "Gauge Update: ";
    private final FROM : String = " from: ";
    private final TO : String = " to: ";
    // throws Exception
    public function update(gauge : GameConfigurationGauge) : Void {
        var gameConfigurationSingleton : GameConfigurationSingleton = GameConfigurationSingleton.getInstance();
        var gameConfiguration : GameConfiguration = gameConfigurationSingleton.getInstanceByName(gauge.getLabel());
        final smallIntegerSingletonFactory : SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        var value : Null<Int> = smallIntegerSingletonFactory.getAt(gauge.getValue() + jre.lang.JavaObject.intValue(gameConfiguration.getMinValue()));
        var stringBuffer : StringMaker = new StringMaker();
        stringBuffer.append(this.GAUGE_UPDATE);
        stringBuffer.append(gameConfiguration.getName());
        stringBuffer.append(this.FROM);
        stringBuffer.appendint(jre.lang.JavaNumber.toInt(jre.lang.JavaObject.intValue(gameConfiguration.getValue())));
        stringBuffer.append(this.TO);
        stringBuffer.appendint(jre.lang.JavaNumber.toInt(jre.lang.JavaNumber.toInt(value)));
        this.logUtil.putF(Std.string(stringBuffer), this, this.commonStrings.UPDATE);
        gameConfiguration.setValue(value);
    }

    // throws Exception
    public function setDefault(gauge : GameConfigurationGauge) : Void {
        var gameConfigurationSingleton : GameConfigurationSingleton = GameConfigurationSingleton.getInstance();
        var gameConfiguration : GameConfiguration = gameConfigurationSingleton.getInstanceByName(gauge.getLabel());
        var stringBuffer : StringMaker = new StringMaker();
        stringBuffer.append("Gauge Default: ");
        stringBuffer.append(gameConfiguration.getName());
        stringBuffer.append(this.TO);
        stringBuffer.appendint(jre.lang.JavaNumber.toInt(jre.lang.JavaObject.intValue(gameConfiguration.getDefaultValue())));
        this.logUtil.putF(Std.string(stringBuffer), this, "setDefault");
        gauge.setValue(jre.lang.JavaObject.intValue(gameConfiguration.getDefaultValue()) - jre.lang.JavaObject.intValue(gameConfiguration.getMinValue()));
        gameConfiguration.setValue(gameConfiguration.getDefaultValue());
    }

    // throws Exception
    public function updateChallange(gameOptionsForm : GameOptionsForm, gameConfiguration : GameConfiguration) : Void {
        var gameConfigurationSingleton : GameConfigurationSingleton = GameConfigurationSingleton.getInstance();
        var gameConfigurationCentral : GameConfigurationCentral = GameConfigurationCentral.getInstance();
        if (gameConfiguration == gameConfigurationCentral.CHALLENGE_LEVEL) {
            this.logUtil.putF(this.commonStrings.START, this, "updateChallange");
            gameConfigurationCentral.COLLIDE_DAMAGE.setValue(gameConfiguration.getValue());
            gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL.setValue(gameConfiguration.getValue());
            gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL.setValue(gameConfiguration.getValue());
            gameConfigurationCentral.SPEED_CHALLENGE_LEVEL.setValue(gameConfiguration.getValue());
            final size : Int = gameOptionsForm.size();
            for (index in 0...size) {
                var item : Item = gameOptionsForm.get(index);
                if (Std.isOfType(item, GameConfigurationGauge)) {
                    var gauge : GameConfigurationGauge = (cast item : GameConfigurationGauge);
                    var name : String = item.getLabel();
                    var nextGameConfiguration : GameConfiguration = gameConfigurationSingleton.getInstanceByName(name);
                    if (nextGameConfiguration == gameConfigurationCentral.COLLIDE_DAMAGE) {
                        gauge.setValue(jre.lang.JavaObject.intValue(gameConfigurationCentral.COLLIDE_DAMAGE.getValue()) - jre.lang.JavaObject.intValue(gameConfiguration.getMinValue()));
                    } else if (nextGameConfiguration == gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL) {
                        gauge.setValue(jre.lang.JavaObject.intValue(gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL.getValue()) - jre.lang.JavaObject.intValue(gameConfiguration.getMinValue()));
                    } else if (nextGameConfiguration == gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL) {
                        gauge.setValue(jre.lang.JavaObject.intValue(gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL.getValue()) - jre.lang.JavaObject.intValue(gameConfiguration.getMinValue()));
                    } else if (nextGameConfiguration == gameConfigurationCentral.SPEED_CHALLENGE_LEVEL) {
                        gauge.setValue(jre.lang.JavaObject.intValue(gameConfigurationCentral.SPEED_CHALLENGE_LEVEL.getValue()) - jre.lang.JavaObject.intValue(gameConfiguration.getMinValue()));
                    }
                }
            }
        }
    }

    private var COMPETITION_VALUE : Int = 1;
    public function updateCompetitionValue() : Void {
        this.logUtil.putF(this.commonStrings.START, this, "updateCompetitionValue");
        var gameConfigurationCentral : GameConfigurationCentral = GameConfigurationCentral.getInstance();
        this.COMPETITION_VALUE = jre.lang.JavaObject.intValue(gameConfigurationCentral.COLLIDE_DAMAGE.getValue()) + jre.lang.JavaObject.intValue(gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL.getValue()) + jre.lang.JavaObject.intValue(gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL.getValue()) + jre.lang.JavaObject.intValue(gameConfigurationCentral.SPEED_CHALLENGE_LEVEL.getValue());
        this.COMPETITION_VALUE = (this.COMPETITION_VALUE >> 2);
    }

    public function getCompetitionValue() : Int {
        return this.COMPETITION_VALUE;
    }

    public function new() {
    }
}

