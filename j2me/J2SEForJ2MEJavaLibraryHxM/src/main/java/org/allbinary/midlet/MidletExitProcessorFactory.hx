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
package org.allbinary.midlet;

import javax.microedition.midlet.MIDlet;
import org.allbinary.AppletUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.canvas.Processor;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class MidletExitProcessorFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new MidletExitProcessorFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : MidletExitProcessorFactory;
    private static function get_instance() : MidletExitProcessorFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : MidletExitProcessorFactory
    #else
    private static final instance : MidletExitProcessorFactory = new MidletExitProcessorFactory()
    #end
    ;
    public static function getInstance() : MidletExitProcessorFactory {
        return MidletExitProcessorFactory.instance;
    }

    public function getExitInstance(midlet : MIDlet) : Processor {
        if (AppletUtil.isAppletLoader(midlet) || J2MEUtil.isJ2ME()) {
            return Processor.getInstance();
        } else {
            return new MidletExitProcessor(midlet);
        }
    }

    public function new() {
    }
}

