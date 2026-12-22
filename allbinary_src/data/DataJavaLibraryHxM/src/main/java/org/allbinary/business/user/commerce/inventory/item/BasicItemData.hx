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
package org.allbinary.business.user.commerce.inventory.item;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class BasicItemData {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new BasicItemData();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : BasicItemData;
    private static function get_instance() : BasicItemData { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : BasicItemData
    #else
    private static final instance : BasicItemData = new BasicItemData()
    #end
    ;
    public static function getInstance() : BasicItemData {
        return BasicItemData.instance;
    }

    public final ITEM : String = "BASICITEM";
    public final TOTAL : String = "BASICITEM_TOTAL";
    public final ID : String = "BASICITEM_ID";
    public final NUMBER : String = "BASICITEM_NUMBER";
    public final INBASKETS : String = "BASICITEM_IN_BASKETS";
    public final WEIGHT : String = "BASICITEM_WEIGHT";
    public final NEWORUSED : String = "BASICITEM_NEW_OR_USED";
    public final SUMMARY : String = "BASICITEM_SUMMARY";
    public final DISTRIBUTOR : String = "BASICITEM_DISTRIBUTOR";
    public final IDUSEDBYDISTRIBUTOR : String = "BASICITEM_IDUSEDBYDISTRIBUTOR";
    public final PRODUCEDBY : String = "BASICITEM_PRODUCEDBY";
    public final PRODUCTIONDATE : String = "BASICITEM_PRODUCTIONDATE";
    public final STARTPRODUCTIONDATE : String = "BASICITEM_STARTPRODUCTIONDATE";
    public final DESCRIPTION : String = "BASICITEM_DESCRIPTION";
    public final KEYWORDS : String = "BASICITEM_KEYWORDS";
    public final CATEGORY : String = "BASICITEM_CATEGORY";
    public final TYPE : String = "BASICITEM_TYPE";
    public final IMAGE : String = "BASICITEM_IMG";
    public final SMALLIMAGE : String = "BASICITEM_SMALL_IMG";
    public final MEDIUMIMAGE : String = "BASICITEM_MEDIUM_IMG";
    public final LARGEIMAGE : String = "BASICITEM_LARGE_IMG";
    public final PRICE : String = "BASICITEM_PRICE";
    public final COMMENT : String = "BASICITEM_COMMENT";
    public final CUSTOMS : String = "BASICITEM_CUSTOMS";
    public final DOWNLOADS : String = "BASICITEM_DOWNLOADS";
    public final GROUPS : String = "BASICITEM_GROUPS";
    public final OPTIONS : String = "BASICITEM_OPTIONS";
    public final PERMISSIONS : String = "BASICITEM_PERMISSIONS";
    public final SPECIALS : String = "BASICITEM_SPECIALS";
    public function new() {
    }
}

