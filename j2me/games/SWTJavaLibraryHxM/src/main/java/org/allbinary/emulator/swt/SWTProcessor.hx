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
package org.allbinary.emulator.swt;

import org.allbinary.thread.NullRunnable;
import org.eclipse.swt.widgets.Display;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class SWTProcessor {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new SWTProcessor();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : SWTProcessor;
    private static function get_instance() : SWTProcessor { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : SWTProcessor
    #else
    private static final instance : SWTProcessor = new SWTProcessor()
    #end
    ;
    public static function getInstance() : SWTProcessor {
        return SWTProcessor.instance;
    }

    public function new() {
    }

    public var runnable : Runnable = NullRunnable.getInstance();
    public function process(display : Display) : Void {
        display.sleep();
    }

}

