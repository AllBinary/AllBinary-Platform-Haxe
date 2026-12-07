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
package org.allbinary.graphics;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class ScreenListenerHandler {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ScreenListenerHandler();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ScreenListenerHandler;
    private static function get_instance() : ScreenListenerHandler { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ScreenListenerHandler
    #else
    private static final instance : ScreenListenerHandler = new ScreenListenerHandler()
    #end
    ;
    public static function getInstance() : ScreenListenerHandler {
        return ScreenListenerHandler.instance;
    }

    private var screenListenerInterface : ScreenListenerInterface = new ScreenEmptyListener();
    public function setListener(screenListenerInterface : ScreenListenerInterface) : Void {
        this.screenListenerInterface = screenListenerInterface;
    }

    public function fireWithState(isFullScreen : Bool) : Void {
        this.screenListenerInterface.onFullScreen(isFullScreen);
    }

    public function fire() : Void {
        this.screenListenerInterface.onFullScreenDisplay();
    }

    public function new() {
    }
}

