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
package org.allbinary.graphics.j2me.workarea.canvas.event;

import jre.util.EventListener;
//import javax.swing.event.EventListenerList;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class MyCanvasEventService {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_listenerList = new EventListenerList();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_listenerList : EventListenerList;
    private static function get_listenerList() : EventListenerList { ensureJavaStaticFields(); return jvalue_listenerList; }
    private static function set_listenerList(v : EventListenerList) : EventListenerList { ensureJavaStaticFields(); return jvalue_listenerList = v; }
    private static var listenerList(get, set) : EventListenerList
    #else
    private static var listenerList : EventListenerList = new EventListenerList()
    #end
    ;
    public static var DELETE : String = "delete";
    public static var DUPLICATE : String = "duplicate";
    public static var SELECT : String = "select";
    public static var ROTATE : String = "rotate";
    public static var EXPLODE : String = "explode";
    public static var AUTOEXPLODE : String = "autoExplode";
    public static var CENTER : String = "center";
    public function new() {
    }

    // synchronized
    public static function addListener(listener : MyCanvasEventListener) : Void {
        MyCanvasEventService.listenerList.add((cast (cast std.Type.getClass(listener) : Class<Dynamic>) : Class<Dynamic>), (cast listener : EventListener));
    }

    // synchronized
    public static function removeListener(listener : MyCanvasEventListener) : Void {
        MyCanvasEventService.listenerList.remove((cast (cast std.Type.getClass(listener) : Class<Dynamic>) : Class<Dynamic>), (cast listener : EventListener));
    }

    // throws Exception
    // synchronized
    public static function fire(evt : MyCanvasEvent) : Void {
        var listeners : haxe.ds.Vector<Any> = listenerList.getListenerList();
        {
            var i : Int = 0;
            while (i < listeners.length) {
            if (listeners[i] == std.Type.getClass(listeners[i + 1])) {
                if (jre.lang.JavaObject.compareTo(evt.getCommand(), MyCanvasEventService.DELETE) == 0) {
                    ((cast listeners[i + 1] : MyCanvasEventListener)).delete(evt);
                } else if (jre.lang.JavaObject.compareTo(evt.getCommand(), MyCanvasEventService.DUPLICATE) == 0) {
                    ((cast listeners[i + 1] : MyCanvasEventListener)).duplicate(evt);
                } else if (jre.lang.JavaObject.compareTo(evt.getCommand(), MyCanvasEventService.SELECT) == 0) {
                    ((cast listeners[i + 1] : MyCanvasEventListener)).select(evt);
                } else if (jre.lang.JavaObject.compareTo(evt.getCommand(), MyCanvasEventService.ROTATE) == 0) {
                    ((cast listeners[i + 1] : MyCanvasEventListener)).rotate(evt);
                } else if (jre.lang.JavaObject.compareTo(evt.getCommand(), MyCanvasEventService.EXPLODE) == 0) {
                    ((cast listeners[i + 1] : MyCanvasEventListener)).explode(evt);
                } else if (jre.lang.JavaObject.compareTo(evt.getCommand(), MyCanvasEventService.AUTOEXPLODE) == 0) {
                    ((cast listeners[i + 1] : MyCanvasEventListener)).autoExplode(evt);
                } else if (jre.lang.JavaObject.compareTo(evt.getCommand(), MyCanvasEventService.CENTER) == 0) {
                    ((cast listeners[i + 1] : MyCanvasEventListener)).center(evt);
                }
            }
                i += 2;
            }
        }
    }

}

