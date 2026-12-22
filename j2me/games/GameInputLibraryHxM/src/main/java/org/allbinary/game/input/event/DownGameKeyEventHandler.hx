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
class DownGameKeyEventHandler extends DownGameKeyEventHandlerBase {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new DownGameKeyEventHandler();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : DownGameKeyEventHandler;
    private static function get_instance() : DownGameKeyEventHandler { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : DownGameKeyEventHandler
    #else
    private static final instance : DownGameKeyEventHandler = new DownGameKeyEventHandler()
    #end
    ;
    private static final instanceArray : haxe.ds.Vector<DownGameKeyEventHandlerBase> = haxe.ds.Vector.fromArrayCopy(([new DownGameKeyEventHandlerBase(), new DownGameKeyEventHandlerBase(), new DownGameKeyEventHandlerBase(), new DownGameKeyEventHandlerBase(), new DownGameKeyEventHandlerBase(), new DownGameKeyEventHandlerBase()] : Array<DownGameKeyEventHandlerBase>));
    public static function getInstance() : DownGameKeyEventHandler {
        return DownGameKeyEventHandler.instance;
    }

    private final playerInputIdFactory : LocalPlayerInputIdFactory;
    public function getInstanceForDevice(deviceId : Int) : DownGameKeyEventHandlerBase {
        final playerInputId : Int = this.playerInputIdFactory.getPlayerForDevice(deviceId);
        return DownGameKeyEventHandler.instanceArray[playerInputId];
    }

    public function getInstanceForPlayer(playerInputId : Int) : DownGameKeyEventHandlerBase {
        return DownGameKeyEventHandler.instanceArray[playerInputId];
    }

    public function new() {
        super();
        this.playerInputIdFactory = LocalPlayerInputIdFactory.getInstance();
    }

    public override function removeAllListeners() : Void {
        super.removeAllListeners();
        {
            var index : Int = DownGameKeyEventHandler.instanceArray.length - 1;
            while (index >= 0) {
            DownGameKeyEventHandler.instanceArray[index].removeAllListeners();
                index--;
            }
        }
    }

    public override function removeListenerSingleThreaded(eventListenerInterface : EventListenerInterface) : Void {
        super.removeListenerSingleThreaded(eventListenerInterface);
        {
            var index : Int = DownGameKeyEventHandler.instanceArray.length - 1;
            while (index >= 0) {
            DownGameKeyEventHandler.instanceArray[index].removeListenerSingleThreaded(eventListenerInterface);
                index--;
            }
        }
    }

    // synchronized
    public override function removeListener(eventListenerInterface : EventListenerInterface) : Void {
        super.removeListener(eventListenerInterface);
        {
            var index : Int = DownGameKeyEventHandler.instanceArray.length - 1;
            while (index >= 0) {
            DownGameKeyEventHandler.instanceArray[index].removeListener(eventListenerInterface);
                index--;
            }
        }
    }

}

