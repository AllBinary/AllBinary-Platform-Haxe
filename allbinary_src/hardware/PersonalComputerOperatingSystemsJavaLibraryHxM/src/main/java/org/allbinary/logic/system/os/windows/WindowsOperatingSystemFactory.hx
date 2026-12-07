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
package org.allbinary.logic.system.os.windows;

import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;
import org.allbinary.logic.system.os.GenericOperatingSystem;
import org.allbinary.logic.system.os.NoOperatingSystem;
import org.allbinary.logic.system.os.OperatingSystems;
import org.allbinary.logic.system.os.SystemProperties;
import org.allbinary.string.CommonStrings;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class WindowsOperatingSystemFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new WindowsOperatingSystemFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : WindowsOperatingSystemFactory;
    private static function get_instance() : WindowsOperatingSystemFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : WindowsOperatingSystemFactory
    #else
    private static final instance : WindowsOperatingSystemFactory = new WindowsOperatingSystemFactory()
    #end
    ;
    public static function getInstance() : WindowsOperatingSystemFactory {
        return WindowsOperatingSystemFactory.instance;
    }

    public function new() {
    }

    public function getOperatingSystemInstance() : GenericOperatingSystem {
        try {
            final operatingSystems : OperatingSystems = OperatingSystems.getInstance();
            final osName : String = SystemProperties.getInstance().getName();
            var operatingSystemInterface : GenericOperatingSystem = null;
            if (Reflect.compare(osName, operatingSystems.WINDOWS_NT) == 0) {
                operatingSystemInterface = new WindowsOS();
            } else if (Reflect.compare(osName, operatingSystems.WINDOWS_10) == 0) {
                operatingSystemInterface = new WindowsOS();
            } else if (Reflect.compare(osName, operatingSystems.WINDOWS_11) == 0) {
                operatingSystemInterface = new WindowsOS();
            } else if (Reflect.compare(osName, operatingSystems.WINDOWS2000) == 0) {
                operatingSystemInterface = new WindowsOS();
            } else if (Reflect.compare(osName, operatingSystems.WINDOWS_XP) == 0) {
                operatingSystemInterface = new WindowsOS();
            } else if (Reflect.compare(osName, operatingSystems.WINDOWS_VISTA) == 0) {
                operatingSystemInterface = new WindowsOS();
            } else {
                if (operatingSystems.isUnknownSpecificOSAllowed()) {
                    operatingSystemInterface = new WindowsOS();
                } else {
                    throw new jre.lang.JavaException("Specific Windows OS Not Supported: " + osName);
                }
            }
            return operatingSystemInterface;
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().FACTORYERROR)) {
                final commonStrings : CommonStrings = CommonStrings.getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            return NoOperatingSystem.NO_OPERATING_SYSTEM;
        }
    }

}

