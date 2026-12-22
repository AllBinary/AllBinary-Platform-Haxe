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
package org.allbinary.debug;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class NoDebug implements DebugInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_SINGLETON = new NoDebug();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_SINGLETON : DebugInterface;
    private static function get_SINGLETON() : DebugInterface { ensureJavaStaticFields(); return jvalue_SINGLETON; }
    private static function set_SINGLETON(v : DebugInterface) : DebugInterface { ensureJavaStaticFields(); return jvalue_SINGLETON = v; }
    private static var SINGLETON(get, set) : DebugInterface
    #else
    private static var SINGLETON : DebugInterface = new NoDebug()
    #end
    ;
    public static function getInstance() : DebugInterface {
        return NoDebug.SINGLETON;
    }

    public function start() : Void {
    }

    public function stop() : Void {
    }

    public function getMaxTime() : haxe.Int64 {
        return 10000;
    }

    public function getStartTime() : haxe.Int64 {
        return 0;
    }

    public function isRunning() : Bool {
        return false;
    }

    public function new() {
    }
}

