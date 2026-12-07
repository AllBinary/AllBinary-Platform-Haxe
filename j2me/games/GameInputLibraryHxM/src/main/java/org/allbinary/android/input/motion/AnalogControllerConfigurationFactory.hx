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
package org.allbinary.android.input.motion;

import org.allbinary.android.input.motion.event.AnalogControllerConfigurationEvent;
import org.allbinary.android.input.motion.event.AnalogControllerConfigurationEventHandler;
import org.allbinary.logic.math.ScaleFactorFactory;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class AnalogControllerConfigurationFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new AnalogControllerConfigurationFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : AnalogControllerConfigurationFactory;
    private static function get_instance() : AnalogControllerConfigurationFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : AnalogControllerConfigurationFactory
    #else
    private static final instance : AnalogControllerConfigurationFactory = new AnalogControllerConfigurationFactory()
    #end
    ;
    public static function getInstance() : AnalogControllerConfigurationFactory {
        return AnalogControllerConfigurationFactory.instance;
    }

    public final SCALE_FACTOR : Int = ScaleFactorFactory.getInstance().DEFAULT_SCALE_FACTOR;
    public final SCALE_VALUE : Int = ScaleFactorFactory.getInstance().DEFAULT_SCALE_VALUE;
    private var available : Bool = false;
    private final analogControllerConfigurationEvent : AnalogControllerConfigurationEvent;
    public function new() {
        this.analogControllerConfigurationEvent = new AnalogControllerConfigurationEvent(this);
    }

    public function isAvailable() : Bool {
        return this.available;
    }

    // throws Exception
    public function setAvailable(available : Bool) : Void {
        this.available = available;
        AnalogControllerConfigurationEventHandler.getInstance().fireEvent(this.analogControllerConfigurationEvent);
    }

}

