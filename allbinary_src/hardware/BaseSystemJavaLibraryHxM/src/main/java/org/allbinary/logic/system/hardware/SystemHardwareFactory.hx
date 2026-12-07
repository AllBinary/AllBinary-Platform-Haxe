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

import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.system.os.GenericOperatingSystem;
import org.allbinary.string.CommonStrings;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class SystemHardwareFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new SystemHardwareFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : SystemHardwareFactory;
    private static function get_instance() : SystemHardwareFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : SystemHardwareFactory
    #else
    private static final instance : SystemHardwareFactory = new SystemHardwareFactory()
    #end
    ;
    public static function getInstance() : SystemHardwareFactory {
        return SystemHardwareFactory.instance;
    }

    private final commonStrings : CommonStrings = CommonStrings.getInstance();
    private var hardwareInterface : HardwareInterface = NoHardware.getInstance();
    public function new() {
    }

    public function getInstanceFor(operatingSystemInterface : GenericOperatingSystem) : HardwareInterface {
        try {
            if (this.hardwareInterface == NoHardware.getInstance()) {
                this.hardwareInterface = HardwareFactory.getInstance().getInstanceFor(operatingSystemInterface);
            }
            this.logUtil.putF("Found Hardware", this, this.commonStrings.CONSTRUCTOR);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
        return this.hardwareInterface;
    }

    public static function static_toString() : String {
        final systemHardwareFactory : SystemHardwareFactory = SystemHardwareFactory.getInstance();
        final osBuffer : StringMaker = new StringMaker();
        osBuffer.append("Hardware Info: \n");
        if (systemHardwareFactory.hardwareInterface != null) {
            osBuffer.append(Std.string(systemHardwareFactory.hardwareInterface));
        } else {
            osBuffer.append(StringUtil.getInstance().NULL_STRING);
        }
        return Std.string(osBuffer);
    }

}

