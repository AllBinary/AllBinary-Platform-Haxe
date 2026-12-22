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
package org.allbinary.business.advertisement.campaign;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class AdvertisementCampaignData {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new AdvertisementCampaignData();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : AdvertisementCampaignData;
    private static function get_instance() : AdvertisementCampaignData { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : AdvertisementCampaignData
    #else
    private static final instance : AdvertisementCampaignData = new AdvertisementCampaignData()
    #end
    ;
    public static function getInstance() : AdvertisementCampaignData {
        return AdvertisementCampaignData.instance;
    }

    public function new() {
    }

    public final NAME : String = "ADVERTISEMENTCAMPAIGN_NAME";
    public final DESCRIPTION : String = "ADVERTISEMENTCAMPAIGN_DESCRIPTION";
    public final CONFIG : String = "ADVERTISEMENTCAMPAIGN_CONFIG";
}

