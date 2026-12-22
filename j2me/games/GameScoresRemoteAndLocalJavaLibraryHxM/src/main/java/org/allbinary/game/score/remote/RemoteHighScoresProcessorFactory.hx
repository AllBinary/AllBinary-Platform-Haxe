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
package org.allbinary.game.score.remote;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class RemoteHighScoresProcessorFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_SINGLETON = new RemoteHighScoresProcessor();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_SINGLETON : RemoteHighScoresProcessorInterface;
    private static function get_SINGLETON() : RemoteHighScoresProcessorInterface { ensureJavaStaticFields(); return jvalue_SINGLETON; }
    private static var SINGLETON(get, never) : RemoteHighScoresProcessorInterface
    #else
    private static final SINGLETON : RemoteHighScoresProcessorInterface = new RemoteHighScoresProcessor()
    #end
    ;
    public static function getInstance() : RemoteHighScoresProcessorInterface {
        return RemoteHighScoresProcessorFactory.SINGLETON;
    }

    public function new() {
    }
}

