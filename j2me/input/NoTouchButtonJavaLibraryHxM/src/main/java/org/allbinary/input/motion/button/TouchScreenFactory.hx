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
package org.allbinary.input.motion.button;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class TouchScreenFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_SINGLETON = new TouchScreenFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_SINGLETON : TouchScreenFactory;
    private static function get_SINGLETON() : TouchScreenFactory { ensureJavaStaticFields(); return jvalue_SINGLETON; }
    private static var SINGLETON(get, never) : TouchScreenFactory
    #else
    private static final SINGLETON : TouchScreenFactory = new TouchScreenFactory()
    #end
    ;
    private var multiTouch : Bool = false;
    private var touch : Bool = false;
    private var touchScreenType : TouchScreenType = TouchScreenTypesFactory.getInstance().NOTOUCH;
    public function new() {
    }

    public static function getInstance() : TouchScreenFactory {
        return TouchScreenFactory.SINGLETON;
    }

    public function isMultiTouch() : Bool {
        return this.multiTouch;
    }

    public function setTouch(touch : Bool) : Void {
    }

    public function isTouch() : Bool {
        return this.touch;
    }

    public function getTouchScreenType() : TouchScreenType {
        return this.touchScreenType;
    }

}

