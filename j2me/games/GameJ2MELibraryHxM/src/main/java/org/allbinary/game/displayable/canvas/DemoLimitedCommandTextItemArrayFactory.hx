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
class DemoLimitedCommandTextItemArrayFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new DemoLimitedCommandTextItemArrayFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : DemoLimitedCommandTextItemArrayFactory;
    private static function get_instance() : DemoLimitedCommandTextItemArrayFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : DemoLimitedCommandTextItemArrayFactory
    #else
    private static final instance : DemoLimitedCommandTextItemArrayFactory = new DemoLimitedCommandTextItemArrayFactory()
    #end
    ;
    private final commandTextItemArrayFactory : CommandTextItemArrayFactory = new CommandTextItemArrayFactory(new LimitCommandsVisitor());
    public static function getInstance() : DemoLimitedCommandTextItemArrayFactory {
        return DemoLimitedCommandTextItemArrayFactory.instance;
    }

    public function getCommandTextItemArrayFactory() : CommandTextItemArrayFactory {
        return this.commandTextItemArrayFactory;
    }

    public function new() {
    }
}

