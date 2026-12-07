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

import org.eclipse.swt.widgets.Display;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class SWTRunnableProcessor extends SWTProcessor {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instanceR = new SWTRunnableProcessor();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instanceR : SWTRunnableProcessor;
    private static function get_instanceR() : SWTRunnableProcessor { ensureJavaStaticFields(); return jvalue_instanceR; }
    private static var instanceR(get, never) : SWTRunnableProcessor
    #else
    private static final instanceR : SWTRunnableProcessor = new SWTRunnableProcessor()
    #end
    ;
    public static function getInstance() : SWTRunnableProcessor {
        return SWTRunnableProcessor.instanceR;
    }

    public function new() {
        super();
    }

    public override function process(display : Display) : Void {
        this.runnable.run();
    }

}

