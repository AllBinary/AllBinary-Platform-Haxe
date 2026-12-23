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
package org.allbinary.media.audio;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class EarlySoundsFactory extends BaseSoundsFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new EarlySoundsFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : EarlySoundsFactory;
    private static function get_instance() : EarlySoundsFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : EarlySoundsFactory
    #else
    private static final instance : EarlySoundsFactory = new EarlySoundsFactory()
    #end
    ;
    // throws Exception
    public override function getSoundInterfaceArray() : haxe.ds.Vector<Sound> {
        var soundInterfaceArray : haxe.ds.Vector<Sound> = haxe.ds.Vector.fromArrayCopy([for (index in 0...2) null]);
        var index : Int = 0;
        { var jta_N65734 = soundInterfaceArray; var jti_N65734 : Int = index++; jta_N65734[jti_N65734] = SelectSound.getInstance(); };
        { var jta_N65784 = soundInterfaceArray; var jti_N65784 : Int = index++; jta_N65784[jti_N65784] = ErrorSound.getInstance(); };
        return soundInterfaceArray;
    }

    public static function getInstance() : EarlySoundsFactory {
        return EarlySoundsFactory.instance;
    }

    public function new() {
        super();
    }
}

