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
package org.allbinary.logic.system.security.licensing;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class AbeClientInformationData {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new AbeClientInformationData();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : AbeClientInformationData;
    private static function get_instance() : AbeClientInformationData { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : AbeClientInformationData
    #else
    private static final instance : AbeClientInformationData = new AbeClientInformationData()
    #end
    ;
    public static function getInstance() : AbeClientInformationData {
        return AbeClientInformationData.instance;
    }

    public function new() {
    }

    public final KEY : String = "KEY";
    public final NAME : String = "NAME";
    public final VERSION : String = "VERSION";
    public final SPECIALNAME : String = "SPECIALNAME";
    public final LICENSEID : String = "LICENSEID";
    public final LICENSE_TYPE : String = "LICENSETYPE";
    public final PREVIOUSLICENSEID : String = "PREVIOUSLICENSEID";
    public final OSNAME : String = "OSNAME";
    public final OSARCH : String = "OSARCH";
    public final OSVERSION : String = "OSVERSION";
    public final OS : String = "OS";
    public final HARDWARE : String = "HARDWARE";
    public final LICENSESERVERS : String = "LICENSESERVERS";
    public final NEWLICENSE : String = "NEWLICENSE";
    public final ISNEW : String = "ISNEW";
    public final SPECIAL : String = "SPECIAL";
}

