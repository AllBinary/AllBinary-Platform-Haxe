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

import org.allbinary.TsUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.system.hardware.android.AndroidHardware;
import org.allbinary.logic.system.os.GenericOperatingSystem;
import org.allbinary.logic.system.os.OperatingSystems;
import org.allbinary.string.CommonStrings;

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

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : HardwareFactory;
    private static function get_instance() : HardwareFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : HardwareFactory
    #else
    private static final instance : HardwareFactory = new HardwareFactory()
    #end
    ;
    public static function getInstance() : HardwareFactory {
        return HardwareFactory.instance;
    }

    private final tsUtil : TsUtil = TsUtil.getInstance();
    public function new() {
    }

    // throws Exception
    public function getInstanceFor(os : GenericOperatingSystem) : HardwareInterface {
        try {
            final operatingSystems : OperatingSystems = OperatingSystems.getInstance();
            if (this.tsUtil.compareTo(os.getName(), operatingSystems.ANDROID) == 0) {
                return new AndroidHardware();
            } else if (this.tsUtil.compareTo(os.getName(), operatingSystems.HARMONY) == 0) {
                return new AndroidHardware();
            }
            throw new jre.lang.JavaException("No Hardware Imp for: " + os.getName());
        } catch (e : haxe.Exception) {
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            this.logUtil.put("Ignoring Exception Returning NoHardware", this, commonStrings.GET_INSTANCE, e);
            return new NoHardware();
        }
    }

}

