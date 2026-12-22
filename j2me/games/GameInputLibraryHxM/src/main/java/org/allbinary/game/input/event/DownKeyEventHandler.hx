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
package org.allbinary.game.input.event;

import org.allbinary.game.input.LocalPlayerInputIdFactory;
import org.allbinary.logic.util.event.EventListenerInterface;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class DownKeyEventHandler extends DownKeyEventHandlerBase {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new DownKeyEventHandler();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : DownKeyEventHandler;
    private static function get_instance() : DownKeyEventHandler { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : DownKeyEventHandler
    #else
    private static final instance : DownKeyEventHandler = new DownKeyEventHandler()
    #end
    ;
    private static final instanceArray : haxe.ds.Vector<DownKeyEventHandlerBase> = haxe.ds.Vector.fromArrayCopy(([new DownKeyEventHandlerBase(), new DownKeyEventHandlerBase(), new DownKeyEventHandlerBase(), new DownKeyEventHandlerBase(), new DownKeyEventHandlerBase(), new DownKeyEventHandlerBase()] : Array<DownKeyEventHandlerBase>));
    public static function getInstance() : DownKeyEventHandler {
        return DownKeyEventHandler.instance;
    }

    private final playerInputIdFactory : LocalPlayerInputIdFactory;
    public function getInstanceForDevice(deviceId : Int) : DownKeyEventHandlerBase {
        final playerInputId : Int = this.playerInputIdFactory.getPlayerForDevice(deviceId);
        return DownKeyEventHandler.instanceArray[playerInputId];
    }

    public function getInstanceForPlayer(playerInputId : Int) : DownKeyEventHandlerBase {
        return DownKeyEventHandler.instanceArray[playerInputId];
    }

    public function new() {
        super();
        this.playerInputIdFactory = LocalPlayerInputIdFactory.getInstance();
    }

    public override function removeAllListeners() : Void {
        super.removeAllListeners();
        {
            var index : Int = DownKeyEventHandler.instanceArray.length - 1;
            while (index >= 0) {
            DownKeyEventHandler.instanceArray[index].removeAllListeners();
                index--;
            }
        }
    }

    public override function removeListenerSingleThreaded(eventListenerInterface : EventListenerInterface) : Void {
        super.removeListenerSingleThreaded(eventListenerInterface);
        {
            var index : Int = DownKeyEventHandler.instanceArray.length - 1;
            while (index >= 0) {
            DownKeyEventHandler.instanceArray[index].removeListenerSingleThreaded(eventListenerInterface);
                index--;
            }
        }
    }

    // synchronized
    public override function removeListener(eventListenerInterface : EventListenerInterface) : Void {
        super.removeListener(eventListenerInterface);
        {
            var index : Int = DownKeyEventHandler.instanceArray.length - 1;
            while (index >= 0) {
            DownKeyEventHandler.instanceArray[index].removeListener(eventListenerInterface);
                index--;
            }
        }
    }

}

