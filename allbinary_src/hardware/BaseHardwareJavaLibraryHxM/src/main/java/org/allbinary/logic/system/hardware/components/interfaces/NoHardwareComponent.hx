/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
package org.allbinary.logic.system.hardware.components.interfaces;

import org.allbinary.logic.string.StringUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class NoHardwareComponent implements HardwareComponentInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new NoHardwareComponent();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : NoHardwareComponent;
    private static function get_instance() : NoHardwareComponent { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : NoHardwareComponent
    #else
    private static final instance : NoHardwareComponent = new NoHardwareComponent()
    #end
    ;
    public static function getInstance() : NoHardwareComponent {
        return NoHardwareComponent.instance;
    }

    public function compareTo(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            return this.compareTo_HardwareComponentInterface(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: compareTo");
    }

    public function compareTo_HardwareComponentInterface(componentInterface : HardwareComponentInterface) : Bool {
        if (this == componentInterface) {
            return true;
        }
        return false;
    }

    public function toString() : String {
        return StringUtil.getInstance().NULL_STRING;
    }

    public function new() {
    }
}

