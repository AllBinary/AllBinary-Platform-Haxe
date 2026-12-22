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
package org.allbinary.media;

import android.content.Context;
import android.os.Vibrator;
import org.allbinary.data.resource.ResourceUtil;
import org.allbinary.game.configuration.GameConfigurationCentral;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class AllBinaryVibration extends AllBinaryVibrationME {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_VIBRATION = AllBinaryNoVibration.NO_VIBRATION;
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_VIBRATION : AllBinaryVibrationME;
    private static function get_VIBRATION() : AllBinaryVibrationME { ensureJavaStaticFields(); return jvalue_VIBRATION; }
    private static function set_VIBRATION(v : AllBinaryVibrationME) : AllBinaryVibrationME { ensureJavaStaticFields(); return jvalue_VIBRATION = v; }
    private static var VIBRATION(get, set) : AllBinaryVibrationME
    #else
    private static var VIBRATION : AllBinaryVibrationME = AllBinaryNoVibration.NO_VIBRATION
    #end
    ;
    private final vibrator : Vibrator;
    public function new() {
        super();
        this.vibrator = (cast ResourceUtil.getInstance().getContext().getSystemService(Context.VIBRATOR_SERVICE) : Vibrator);
    }

    public static function getInstance() : AllBinaryVibrationME {
        return AllBinaryVibration.VIBRATION;
    }

    public static function init() : Void {
        if (jre.lang.JavaObject.intValue(GameConfigurationCentral.getInstance().VIBRATION.getValue()) == 0) {
            AllBinaryVibration.VIBRATION = AllBinaryNoVibration.NO_VIBRATION;
        } else {
            AllBinaryVibration.VIBRATION = new AllBinaryVibration();
        }
    }

    public override function vibrate(duration : Int, type : Int, volume : Int) : Void {
        this.vibrator.vibrate(haxe.Int64.ofInt(duration));
    }

}

