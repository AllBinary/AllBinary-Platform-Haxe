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
package org.allbinary.media.graphics.geography.map;

import org.allbinary.game.layer.AllBinaryGameLayer;
import org.allbinary.logic.util.event.EventListenerInterface;
import org.allbinary.logic.util.event.handler.BasicEventHandler;
import org.allbinary.logic.util.event.EventStrings;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GeographicMapEventHandler extends BasicEventHandler {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GeographicMapEventHandler();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GeographicMapEventHandler;
    private static function get_instance() : GeographicMapEventHandler { ensureJavaStaticFields(); return jvalue_instance; }
    private static function set_instance(v : GeographicMapEventHandler) : GeographicMapEventHandler { ensureJavaStaticFields(); return jvalue_instance = v; }
    private static var instance(get, set) : GeographicMapEventHandler
    #else
    private static var instance : GeographicMapEventHandler = new GeographicMapEventHandler()
    #end
    ;
    public static function getInstance() : GeographicMapEventHandler {
        return GeographicMapEventHandler.instance;
    }

    private final list : BasicArrayList;
    public function new() {
        super();
        this.list = new BasicArrayListD();
    }

    public function addListener(gameLayer : AllBinaryGameLayer) : Void {
        if (!this.list.contains(gameLayer)) {
            this.list.add(gameLayer);
        }
    }

    public override function removeAllListeners() : Void {
        this.list.clear();
        super.removeAllListeners();
    }

    public override function removeListener(eventListenerInterface : EventListenerInterface) : Void {
        this.list.remove(eventListenerInterface);
        super.removeListener(eventListenerInterface);
    }

    public override function fireEvent(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            this.fireEvent_();
            return null;
        }
        return super.fireEvent(...args);
    }

    public function fireEvent_() : Void {
        {
            var index : Int = this.list.size();
            while (--index >= 0) {
            try {
                var gameLayer : AllBinaryGameLayer = (cast this.list.get(index) : AllBinaryGameLayer);
                gameLayer.move();
            } catch (e : haxe.Exception) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e);
            }
            }
        }
    }

}

