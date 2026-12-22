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
package org.allbinary.logic.communication.log.config.type;

import org.allbinary.logic.communication.log.config.type.LogConfigTypes;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class LogConfigTypeFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new LogConfigTypeFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : LogConfigTypeFactory;
    private static function get_instance() : LogConfigTypeFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : LogConfigTypeFactory
    #else
    private static final instance : LogConfigTypeFactory = new LogConfigTypeFactory()
    #end
    ;
    public static function getInstance() : LogConfigTypeFactory {
        return LogConfigTypeFactory.instance;
    }

    private final NO_DESCRIPTION : String = "No Description";
    public final INIT_SERVER : LogConfigType;
    public final LOBBY_SERVER : LogConfigType;
    public final GAME_SERVER : LogConfigType;
    public final GAME_SIMULATOR : LogConfigType;
    public final CUSTOM_TYPES : LogConfigType;
    public function new() {
        this.INIT_SERVER = new LogConfigType("Init Server", this.NO_DESCRIPTION);
        this.LOBBY_SERVER = new LogConfigType("Lobby Server", this.NO_DESCRIPTION);
        this.GAME_SERVER = new LogConfigType("Game Server", this.NO_DESCRIPTION);
        this.GAME_SIMULATOR = new LogConfigType("Game Simulator", this.NO_DESCRIPTION);
        this.CUSTOM_TYPES = new LogConfigType("Custom Types", this.NO_DESCRIPTION);
        LogConfigTypes.LOGGING.add(this.INIT_SERVER);
    }

}

