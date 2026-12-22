/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
package org.allbinary;

import org.allbinary.game.commands.GameCommandsFactory;
import org.allbinary.game.configuration.feature.MultiPlayerGameFeatureFactory;
import org.allbinary.graphics.displayable.MyCanvas;
import org.allbinary.logic.system.os.GenericOperatingSystem;
import org.allbinary.logic.system.os.OperatingSystemFactory;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class PostGameCommandFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new PostGameCommandFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : PostGameCommandFactory;
    private static function get_instance() : PostGameCommandFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : PostGameCommandFactory
    #else
    private static final instance : PostGameCommandFactory = new PostGameCommandFactory()
    #end
    ;
    public static function getInstance() : PostGameCommandFactory {
        return PostGameCommandFactory.instance;
    }

    public function addCommands(canvas : MyCanvas) : Void {
        final operatingSystemInterface : GenericOperatingSystem = OperatingSystemFactory.getInstance().getOperatingSystemInstance();
        final gameCommandsFactory : GameCommandsFactory = GameCommandsFactory.getInstance();
        if (!operatingSystemInterface.isOverScan()) {
            canvas.addCommand(gameCommandsFactory.TOGGLE_KEYBOARD);
        }
        MultiPlayerGameFeatureFactory.getInstance().addCommands(canvas);
    }

    public function new() {
    }
}

