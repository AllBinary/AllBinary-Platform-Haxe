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


#if cpp
@:cppFileCode('#include <mutex>')
#end
class AllBinaryNoVibration extends AllBinaryVibrationME {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NO_VIBRATION = new AllBinaryNoVibration();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NO_VIBRATION : AllBinaryVibrationME;
    private static function get_NO_VIBRATION() : AllBinaryVibrationME { ensureJavaStaticFields(); return jvalue_NO_VIBRATION; }
    private static function set_NO_VIBRATION(v : AllBinaryVibrationME) : AllBinaryVibrationME { ensureJavaStaticFields(); return jvalue_NO_VIBRATION = v; }
    public static var NO_VIBRATION(get, set) : AllBinaryVibrationME
    #else
    public static var NO_VIBRATION : AllBinaryVibrationME = new AllBinaryNoVibration()
    #end
    ;
    public override function vibrate(duration : Int, type : Int, volume : Int) : Void {
    }

    public function new() {
        super();
    }
}

