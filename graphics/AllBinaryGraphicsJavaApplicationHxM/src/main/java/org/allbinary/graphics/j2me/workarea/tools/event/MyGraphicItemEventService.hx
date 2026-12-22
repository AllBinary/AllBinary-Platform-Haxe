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
package org.allbinary.graphics.j2me.workarea.tools.event;

import jre.util.EventListener;
//import javax.swing.event.EventListenerList;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class MyGraphicItemEventService {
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
    public static var DESELECT : String = "deselect";
    public static var SELECT : String = "select";
    public static var DUPLICATE : String = "duplicate";
    public static var ROTATE : String = "rotate";
    public function new() {
    }

    // synchronized
    public static function addListener(listener : MyGraphicItemEventListener) : Void {
        MyGraphicItemEventService.listenerList.add((cast (cast std.Type.getClass(listener) : Class<Dynamic>) : Class<Dynamic>), (cast listener : EventListener));
    }

    // synchronized
    public static function removeListener(listener : MyGraphicItemEventListener) : Void {
        MyGraphicItemEventService.listenerList.remove((cast (cast std.Type.getClass(listener) : Class<Dynamic>) : Class<Dynamic>), (cast listener : EventListener));
    }

    // throws Exception
    // synchronized
    public static function fire(evt : MyGraphicItemEvent) : Void {
        var listeners : haxe.ds.Vector<Any> = listenerList.getListenerList();
        {
            var i : Int = 0;
            while (i < listeners.length) {
            if (listeners[i] == std.Type.getClass(listeners[i + 1])) {
                if (jre.lang.JavaObject.compareTo(evt.getCommand(), MyGraphicItemEventService.SELECT) == 0) {
                    ((cast listeners[i + 1] : MyGraphicItemEventListener)).highlight(evt);
                } else if (jre.lang.JavaObject.compareTo(evt.getCommand(), MyGraphicItemEventService.DESELECT) == 0) {
                    ((cast listeners[i + 1] : MyGraphicItemEventListener)).deselect(evt);
                } else if (jre.lang.JavaObject.compareTo(evt.getCommand(), MyGraphicItemEventService.DELETE) == 0) {
                    ((cast listeners[i + 1] : MyGraphicItemEventListener)).delete(evt);
                } else if (jre.lang.JavaObject.compareTo(evt.getCommand(), MyGraphicItemEventService.DUPLICATE) == 0) {
                    ((cast listeners[i + 1] : MyGraphicItemEventListener)).duplicate(evt);
                } else if (jre.lang.JavaObject.compareTo(evt.getCommand(), MyGraphicItemEventService.ROTATE) == 0) {
                    ((cast listeners[i + 1] : MyGraphicItemEventListener)).rotate(evt);
                }
            }
                i += 2;
            }
        }
    }

}

