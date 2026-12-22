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
package org.allbinary.logic.system.os.android;

import org.allbinary.TsUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.system.os.GenericOperatingSystem;
import org.allbinary.logic.system.os.NoOperatingSystem;
import org.allbinary.logic.system.os.OperatingSystems;
import org.allbinary.logic.system.os.SystemProperties;
import org.allbinary.string.CommonStrings;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class AndroidOperatingSystemFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new AndroidOperatingSystemFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : AndroidOperatingSystemFactory;
    private static function get_instance() : AndroidOperatingSystemFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : AndroidOperatingSystemFactory
    #else
    private static final instance : AndroidOperatingSystemFactory = new AndroidOperatingSystemFactory()
    #end
    ;
    public static function getInstance() : AndroidOperatingSystemFactory {
        return AndroidOperatingSystemFactory.instance;
    }

    private final tsUtil : TsUtil = TsUtil.getInstance();
    public function new() {
    }

    // throws Exception
    public function getOperatingSystemInstance() : GenericOperatingSystem {
        try {
            var GenericOperatingSystem : GenericOperatingSystem = null;
            final systemProperties : SystemProperties = SystemProperties.getInstance();
            var osName : String = systemProperties.getName();
            if (this.tsUtil.compareTo(osName, OperatingSystems.getInstance().ANDROID) == 0) {
                GenericOperatingSystem = new AndroidOS();
            } else {
                if (OperatingSystems.getInstance().isUnknownSpecificOSAllowed()) {
                    GenericOperatingSystem = new AndroidOS();
                } else {
                    throw new jre.lang.JavaException("Specific Android OS Not Supported: " + osName);
                }
            }
            return GenericOperatingSystem;
        } catch (e : haxe.Exception) {
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            this.logUtil.put("Failed to get OperatingSystem returning NoOperatingSystem", this, commonStrings.GET_INSTANCE, e);
            return NoOperatingSystem.NO_OPERATING_SYSTEM;
        }
    }

}

