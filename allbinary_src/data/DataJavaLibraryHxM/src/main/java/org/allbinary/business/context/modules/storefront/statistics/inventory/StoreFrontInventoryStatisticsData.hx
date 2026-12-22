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
package org.allbinary.business.context.modules.storefront.statistics.inventory;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class StoreFrontInventoryStatisticsData {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new StoreFrontInventoryStatisticsData();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : StoreFrontInventoryStatisticsData;
    private static function get_instance() : StoreFrontInventoryStatisticsData { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : StoreFrontInventoryStatisticsData
    #else
    private static final instance : StoreFrontInventoryStatisticsData = new StoreFrontInventoryStatisticsData()
    #end
    ;
    public static function getInstance() : StoreFrontInventoryStatisticsData {
        return StoreFrontInventoryStatisticsData.instance;
    }

    public function new() {
    }

    public final NAME : String = "STOREFRONT_INVENTORY_STATISTICS_NAME";
    public final NUMBEROFITEMS : String = "STOREFRONT_INVENTORY_STATISTICS_NUMBER_OF_ITEMS";
    public final TOTALVALUE : String = "STOREFRONT_INVENTORY_STATISTICS_TOTAL_VALUE";
}

