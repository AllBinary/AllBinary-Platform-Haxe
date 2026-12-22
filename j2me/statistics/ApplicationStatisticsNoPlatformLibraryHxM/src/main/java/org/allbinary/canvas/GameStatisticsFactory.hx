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
package org.allbinary.canvas;


//NoPlatform
#if cpp
@:cppFileCode('#include <mutex>')
#end
class GameStatisticsFactory extends BaseGameStatistics {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GameStatisticsFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GameStatisticsFactory;
    private static function get_instance() : GameStatisticsFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GameStatisticsFactory
    #else
    private static final instance : GameStatisticsFactory = new GameStatisticsFactory()
    #end
    ;
    public static function getInstance() : GameStatisticsFactory {
        return GameStatisticsFactory.instance;
    }

    public override function add(string : String) : Void {
    }

    public override function toString() : String {
        throw new jre.lang.JavaException();
    }

    public function new() {
        super();
    }
}

