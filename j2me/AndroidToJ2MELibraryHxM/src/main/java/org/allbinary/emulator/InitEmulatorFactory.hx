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
package org.allbinary.emulator;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class InitEmulatorFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new InitEmulatorFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : InitEmulatorFactory;
    private static function get_instance() : InitEmulatorFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : InitEmulatorFactory
    #else
    private static final instance : InitEmulatorFactory = new InitEmulatorFactory()
    #end
    ;
    public static function getInstance() : InitEmulatorFactory {
        return InitEmulatorFactory.instance;
    }

    public function setInitEmulator(initEmulator : Bool) : Void {
        this.initEmulator = initEmulator;
    }

    public function isInitEmulator() : Bool {
        return this.initEmulator;
    }

    private var initEmulator : Bool = false;
    public function new() {
    }
}

