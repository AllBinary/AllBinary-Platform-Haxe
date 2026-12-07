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
package org.allbinary.game.displayable;

import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler;
import org.allbinary.graphics.displayable.event.DisplayChangeEventListener;
import org.allbinary.logic.util.event.handler.BasicEventHandler;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GameLevelDisplayChangeEventListenersFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GameLevelDisplayChangeEventListenersFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GameLevelDisplayChangeEventListenersFactory;
    private static function get_instance() : GameLevelDisplayChangeEventListenersFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GameLevelDisplayChangeEventListenersFactory
    #else
    private static final instance : GameLevelDisplayChangeEventListenersFactory = new GameLevelDisplayChangeEventListenersFactory()
    #end
    ;
    public static function getInstance() : GameLevelDisplayChangeEventListenersFactory {
        return GameLevelDisplayChangeEventListenersFactory.instance;
    }

    private final list : BasicArrayList = new BasicArrayListD();
    public function add(displayChangeEventListener : DisplayChangeEventListener) : Void {
        this.list.add(displayChangeEventListener);
        DisplayChangeEventHandler.getInstance().addListenerInterface(displayChangeEventListener);
    }

    public function clear() : Void {
        var displayChangeEventHandler : BasicEventHandler = DisplayChangeEventHandler.getInstance();
        var displayChangeEventListener : DisplayChangeEventListener = null;
        {
            var index : Int = this.list.size();
            while (--index >= 0) {
            displayChangeEventListener = (cast this.list.objectArray[index] : DisplayChangeEventListener);
            displayChangeEventHandler.removeListener(displayChangeEventListener);
            }
        }
        this.list.clear();
    }

    public function new() {
    }
}

