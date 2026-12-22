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
package org.allbinary.logic.system.hardware;

import org.allbinary.logic.system.os.GenericOperatingSystem;
import org.allbinary.logic.system.os.OperatingSystems;
import org.allbinary.logic.system.hardware.linux.LinuxHardware;
import org.allbinary.logic.system.hardware.windows.WindowsHardware;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class HardwareFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new HardwareFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : HardwareFactory;
    private static function get_instance() : HardwareFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : HardwareFactory
    #else
    private static final instance : HardwareFactory = new HardwareFactory()
    #end
    ;
    public static function getInstance(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return HardwareFactory.getInstance_();
        }
        if (args.length == 1) {
            return HardwareFactory.getInstance_GenericOperatingSystem(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: getInstance");
    }

    public static function getInstance_() : HardwareFactory {
        return HardwareFactory.instance;
    }

    public function new() {
    }

    // throws Exception
    public static function getInstance_GenericOperatingSystem(os : GenericOperatingSystem) : HardwareInterface {
        try {
            final operatingSystems : OperatingSystems = OperatingSystems.getInstance();
            if (jre.lang.JavaObject.compareTo(os.getName(), operatingSystems.LINUX) == 0) {
                return (cast new LinuxHardware() : HardwareInterface);
            } else if (os.getName().indexOf(operatingSystems.WINDOWS) >= 0) {
                return (cast new WindowsHardware() : HardwareInterface);
            }
            throw new jre.lang.JavaException("No Hardware Imp for: " + os.getName());
        } catch (e : haxe.Exception) {
            throw e;
        }
    }

}

