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
package org.allbinary.business.advertisement.area;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class AdvertisementAreaData {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new AdvertisementAreaData();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : AdvertisementAreaData;
    private static function get_instance() : AdvertisementAreaData { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : AdvertisementAreaData
    #else
    private static final instance : AdvertisementAreaData = new AdvertisementAreaData()
    #end
    ;
    public static function getInstance() : AdvertisementAreaData {
        return AdvertisementAreaData.instance;
    }

    public function new() {
    }

    public final NAME : String = "ADVERTISEMENT_NAME";
    public final DESCRIPTION : String = "ADVERTISEMENT_DESCRIPTION";
    public final CONSTRAINTS : String = "ADVERTISEMENT_CONSTRAINTS";
}

