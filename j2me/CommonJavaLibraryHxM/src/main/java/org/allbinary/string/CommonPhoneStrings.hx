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
package org.allbinary.string;

//import jsinterop.annotations.JsType;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class CommonPhoneStrings {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new CommonPhoneStrings();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : CommonPhoneStrings;
    private static function get_instance() : CommonPhoneStrings { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : CommonPhoneStrings
    #else
    private static final instance : CommonPhoneStrings = new CommonPhoneStrings()
    #end
    ;
    public static function getInstance() : CommonPhoneStrings {
        return CommonPhoneStrings.instance;
    }

    public final UP : String = "UP";
    public final DOWN : String = "DOWN";
    public final LEFT : String = "LEFT";
    public final RIGHT : String = "RIGHT";
    public final ZERO : String = "0";
    public final ONE : String = "1";
    public final TWO : String = "2";
    public final THREE : String = "3";
    public final FOUR : String = "4";
    public final FIVE : String = "5";
    public final SIX : String = "6";
    public final SEVEN : String = "7";
    public final EIGHT : String = "8";
    public final NINE : String = "9";
    public final POUND : String = "#";
    public final STAR : String = "*";
    public final FIRE : String = "FIRE";
    public function new() {
    }
}

