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
package org.allbinary.graphics.displayable.screen;

import javax.microedition.lcdui.Displayable;
import org.allbinary.J2MEUtil;
import org.allbinary.canvas.Processor;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ScreenRepaintProcessorFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ScreenRepaintProcessorFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ScreenRepaintProcessorFactory;
    private static function get_instance() : ScreenRepaintProcessorFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ScreenRepaintProcessorFactory
    #else
    private static final instance : ScreenRepaintProcessorFactory = new ScreenRepaintProcessorFactory()
    #end
    ;
    public static function getInstance() : ScreenRepaintProcessorFactory {
        return ScreenRepaintProcessorFactory.instance;
    }

    public function new() {
    }

    public function create(displayable : Displayable) : Processor {
        if (!J2MEUtil.isJ2ME()) {
            return new ScreenRepaintProcessor(displayable);
        } else {
            return Processor.getInstance();
        }
    }

}

