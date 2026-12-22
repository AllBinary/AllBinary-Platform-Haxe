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
package org.allbinary.logic.system.hardware.components.linux;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class CpuInfo {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_PROCESSOR = new CpuInfo("processor");
            jvalue_VENDORID = new CpuInfo("vendor_id");
            jvalue_CPUFAMILY = new CpuInfo("cpu family");
            jvalue_MODEL = new CpuInfo("model");
            jvalue_MODELNAME = new CpuInfo("model name");
            jvalue_STEPPING = new CpuInfo("stepping");
            jvalue_CPUMHZ = new CpuInfo("cpu MHz");
            jvalue_CACHESIZE = new CpuInfo("cache size");
            jvalue_FDIVBUG = new CpuInfo("fdiv_bug");
            jvalue_HLTBUG = new CpuInfo("hlt_bug");
            jvalue_F00FBUG = new CpuInfo("f00f_bug");
            jvalue_COMABUG = new CpuInfo("coma_bug");
            jvalue_FPU = new CpuInfo("fpu");
            jvalue_FPUEXCEPTION = new CpuInfo("fpu_exception");
            jvalue_CPUIDLEVEL = new CpuInfo("cache size");
            jvalue_WP = new CpuInfo("yes");
            jvalue_FLAGS = new CpuInfo("flags");
            jvalue_BOGOMIPS = new CpuInfo("bogomips");
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    private var name : String;
    public function new(name : String) {
        this.name = name;
    }

    public function toString() : String {
        return this.name;
    }

    #if cpp
    private static var jvalue_PROCESSOR : CpuInfo;
    private static function get_PROCESSOR() : CpuInfo { ensureJavaStaticFields(); return jvalue_PROCESSOR; }
    public static var PROCESSOR(get, never) : CpuInfo
    #else
    public static final PROCESSOR : CpuInfo = new CpuInfo("processor")
    #end
    ;
    #if cpp
    private static var jvalue_VENDORID : CpuInfo;
    private static function get_VENDORID() : CpuInfo { ensureJavaStaticFields(); return jvalue_VENDORID; }
    public static var VENDORID(get, never) : CpuInfo
    #else
    public static final VENDORID : CpuInfo = new CpuInfo("vendor_id")
    #end
    ;
    #if cpp
    private static var jvalue_CPUFAMILY : CpuInfo;
    private static function get_CPUFAMILY() : CpuInfo { ensureJavaStaticFields(); return jvalue_CPUFAMILY; }
    public static var CPUFAMILY(get, never) : CpuInfo
    #else
    public static final CPUFAMILY : CpuInfo = new CpuInfo("cpu family")
    #end
    ;
    #if cpp
    private static var jvalue_MODEL : CpuInfo;
    private static function get_MODEL() : CpuInfo { ensureJavaStaticFields(); return jvalue_MODEL; }
    public static var MODEL(get, never) : CpuInfo
    #else
    public static final MODEL : CpuInfo = new CpuInfo("model")
    #end
    ;
    #if cpp
    private static var jvalue_MODELNAME : CpuInfo;
    private static function get_MODELNAME() : CpuInfo { ensureJavaStaticFields(); return jvalue_MODELNAME; }
    public static var MODELNAME(get, never) : CpuInfo
    #else
    public static final MODELNAME : CpuInfo = new CpuInfo("model name")
    #end
    ;
    #if cpp
    private static var jvalue_STEPPING : CpuInfo;
    private static function get_STEPPING() : CpuInfo { ensureJavaStaticFields(); return jvalue_STEPPING; }
    public static var STEPPING(get, never) : CpuInfo
    #else
    public static final STEPPING : CpuInfo = new CpuInfo("stepping")
    #end
    ;
    #if cpp
    private static var jvalue_CPUMHZ : CpuInfo;
    private static function get_CPUMHZ() : CpuInfo { ensureJavaStaticFields(); return jvalue_CPUMHZ; }
    public static var CPUMHZ(get, never) : CpuInfo
    #else
    public static final CPUMHZ : CpuInfo = new CpuInfo("cpu MHz")
    #end
    ;
    #if cpp
    private static var jvalue_CACHESIZE : CpuInfo;
    private static function get_CACHESIZE() : CpuInfo { ensureJavaStaticFields(); return jvalue_CACHESIZE; }
    public static var CACHESIZE(get, never) : CpuInfo
    #else
    public static final CACHESIZE : CpuInfo = new CpuInfo("cache size")
    #end
    ;
    #if cpp
    private static var jvalue_FDIVBUG : CpuInfo;
    private static function get_FDIVBUG() : CpuInfo { ensureJavaStaticFields(); return jvalue_FDIVBUG; }
    public static var FDIVBUG(get, never) : CpuInfo
    #else
    public static final FDIVBUG : CpuInfo = new CpuInfo("fdiv_bug")
    #end
    ;
    #if cpp
    private static var jvalue_HLTBUG : CpuInfo;
    private static function get_HLTBUG() : CpuInfo { ensureJavaStaticFields(); return jvalue_HLTBUG; }
    public static var HLTBUG(get, never) : CpuInfo
    #else
    public static final HLTBUG : CpuInfo = new CpuInfo("hlt_bug")
    #end
    ;
    #if cpp
    private static var jvalue_F00FBUG : CpuInfo;
    private static function get_F00FBUG() : CpuInfo { ensureJavaStaticFields(); return jvalue_F00FBUG; }
    public static var F00FBUG(get, never) : CpuInfo
    #else
    public static final F00FBUG : CpuInfo = new CpuInfo("f00f_bug")
    #end
    ;
    #if cpp
    private static var jvalue_COMABUG : CpuInfo;
    private static function get_COMABUG() : CpuInfo { ensureJavaStaticFields(); return jvalue_COMABUG; }
    public static var COMABUG(get, never) : CpuInfo
    #else
    public static final COMABUG : CpuInfo = new CpuInfo("coma_bug")
    #end
    ;
    #if cpp
    private static var jvalue_FPU : CpuInfo;
    private static function get_FPU() : CpuInfo { ensureJavaStaticFields(); return jvalue_FPU; }
    public static var FPU(get, never) : CpuInfo
    #else
    public static final FPU : CpuInfo = new CpuInfo("fpu")
    #end
    ;
    #if cpp
    private static var jvalue_FPUEXCEPTION : CpuInfo;
    private static function get_FPUEXCEPTION() : CpuInfo { ensureJavaStaticFields(); return jvalue_FPUEXCEPTION; }
    public static var FPUEXCEPTION(get, never) : CpuInfo
    #else
    public static final FPUEXCEPTION : CpuInfo = new CpuInfo("fpu_exception")
    #end
    ;
    #if cpp
    private static var jvalue_CPUIDLEVEL : CpuInfo;
    private static function get_CPUIDLEVEL() : CpuInfo { ensureJavaStaticFields(); return jvalue_CPUIDLEVEL; }
    public static var CPUIDLEVEL(get, never) : CpuInfo
    #else
    public static final CPUIDLEVEL : CpuInfo = new CpuInfo("cache size")
    #end
    ;
    #if cpp
    private static var jvalue_WP : CpuInfo;
    private static function get_WP() : CpuInfo { ensureJavaStaticFields(); return jvalue_WP; }
    public static var WP(get, never) : CpuInfo
    #else
    public static final WP : CpuInfo = new CpuInfo("yes")
    #end
    ;
    #if cpp
    private static var jvalue_FLAGS : CpuInfo;
    private static function get_FLAGS() : CpuInfo { ensureJavaStaticFields(); return jvalue_FLAGS; }
    public static var FLAGS(get, never) : CpuInfo
    #else
    public static final FLAGS : CpuInfo = new CpuInfo("flags")
    #end
    ;
    #if cpp
    private static var jvalue_BOGOMIPS : CpuInfo;
    private static function get_BOGOMIPS() : CpuInfo { ensureJavaStaticFields(); return jvalue_BOGOMIPS; }
    public static var BOGOMIPS(get, never) : CpuInfo
    #else
    public static final BOGOMIPS : CpuInfo = new CpuInfo("bogomips")
    #end
    ;
}

