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
package org.allbinary.game.displayable.canvas;

import org.allbinary.graphics.form.item.CommandTextItemArrayFactory;
import org.allbinary.graphics.form.item.LimitCommandsVisitor;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GameLimitedCommandTextItemArrayFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GameLimitedCommandTextItemArrayFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GameLimitedCommandTextItemArrayFactory;
    private static function get_instance() : GameLimitedCommandTextItemArrayFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GameLimitedCommandTextItemArrayFactory
    #else
    private static final instance : GameLimitedCommandTextItemArrayFactory = new GameLimitedCommandTextItemArrayFactory()
    #end
    ;
    private final commandTextItemArrayFactory : CommandTextItemArrayFactory = new CommandTextItemArrayFactory(new LimitCommandsVisitor());
    public static function getInstance() : GameLimitedCommandTextItemArrayFactory {
        return GameLimitedCommandTextItemArrayFactory.instance;
    }

    public function getCommandTextItemArrayFactory() : CommandTextItemArrayFactory {
        return this.commandTextItemArrayFactory;
    }

    public function new() {
    }
}

