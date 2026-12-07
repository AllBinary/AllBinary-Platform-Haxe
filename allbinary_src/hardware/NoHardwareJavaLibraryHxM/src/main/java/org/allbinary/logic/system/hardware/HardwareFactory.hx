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
package org.allbinary.logic.system.hardware;

import org.allbinary.logic.system.os.OperatingSystemInterface;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class HardwareFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new HardwareFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : HardwareFactory;
    private static function get_instance() : HardwareFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : HardwareFactory
    #else
    private static final instance : HardwareFactory = new HardwareFactory()
    #end
    ;
    public static function getInstance() : HardwareFactory {
        return HardwareFactory.instance;
    }

    private final SINGLETON : HardwareInterface = NoHardware.getInstance();
    public function new() {
    }

    // throws Exception
    public function getInstanceFor(os : OperatingSystemInterface) : HardwareInterface {
        try {
            return this.SINGLETON;
        } catch (e : haxe.Exception) {
            throw e;
        }
    }

}

