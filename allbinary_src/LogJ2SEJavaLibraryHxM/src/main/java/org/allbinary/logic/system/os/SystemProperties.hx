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
package org.allbinary.logic.system.os;

import org.allbinary.logic.communication.log.PreLogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.string.CommonSeps;
import org.allbinary.string.CommonStrings;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class SystemProperties {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new SystemProperties();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : SystemProperties;
    private static function get_instance() : SystemProperties { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : SystemProperties
    #else
    private static final instance : SystemProperties = new SystemProperties()
    #end
    ;
    public static function getInstance() : SystemProperties {
        return SystemProperties.instance;
    }

    public final commonStrings : CommonStrings = CommonStrings.getInstance();
    private final OS_NAME : String = "os.name";
    private final OS_ARCH : String = "os.arch";
    private final OS_VERSION : String = "os.version";
    private final USER_HOME : String = "user.home";
    public function new() {
    }

    public function getName() : String {
        return System.getProperty(this.OS_NAME);
    }

    public function getArch() : String {
        return System.getProperty(this.OS_ARCH);
    }

    public function getVersion() : String {
        return System.getProperty(this.OS_VERSION);
    }

    public function getUserHomePath() : String {
        return System.getProperty(this.USER_HOME);
    }

    public function getJavaHome() : String {
        try {
            return System.getProperty("java.java.home");
        } catch (e : haxe.Exception) {
            PreLogUtil.putOE(this.commonStrings.EXCEPTION, this, "getJavaHome()", e);
            return StringUtil.getInstance().NULL_STRING;
        }
    }

    public function getTempDir() : String {
        try {
            return System.getProperty("java.io.tmpdir");
        } catch (e : haxe.Exception) {
            PreLogUtil.putOE(this.commonStrings.EXCEPTION, this, "getTempDir()", e);
            return StringUtil.getInstance().NULL_STRING;
        }
    }

    public function getLibraryPath() : String {
        try {
            return System.getProperty("java.library.path");
        } catch (e : haxe.Exception) {
            PreLogUtil.putOE(this.commonStrings.EXCEPTION, this, "getLibraryPath()", e);
            return StringUtil.getInstance().NULL_STRING;
        }
    }

    public function getClassPath() : String {
        try {
            return System.getProperty("java.class.path");
        } catch (e : haxe.Exception) {
            PreLogUtil.putOE(this.commonStrings.EXCEPTION, this, "getClassPath()", e);
            return StringUtil.getInstance().NULL_STRING;
        }
    }

    public function getUserHome() : String {
        try {
            return System.getProperty("user.home");
        } catch (e : haxe.Exception) {
            PreLogUtil.putOE(this.commonStrings.EXCEPTION, this, "getUserHome()", e);
            return StringUtil.getInstance().NULL_STRING;
        }
    }

    public function getUserDir() : String {
        try {
            return System.getProperty("user.dir");
        } catch (e : haxe.Exception) {
            PreLogUtil.putOE(this.commonStrings.EXCEPTION, this, "getUserDir()", e);
            return StringUtil.getInstance().NULL_STRING;
        }
    }

    public function printUsage(anyType : Any) : Void {
        trace(Std.string(new StringMaker().append("Usage: java -cp ").append(this.getClassPath()).append(CommonSeps.getInstance().SPACE).append(std.Type.getClassName(std.Type.getClass(anyType)))));
    }

}

