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
package org.allbinary.business.context.modules.storefront.statistics.users;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class StoreFrontUsersStatisticsData {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new StoreFrontUsersStatisticsData();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : StoreFrontUsersStatisticsData;
    private static function get_instance() : StoreFrontUsersStatisticsData { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : StoreFrontUsersStatisticsData
    #else
    private static final instance : StoreFrontUsersStatisticsData = new StoreFrontUsersStatisticsData()
    #end
    ;
    public function new() {
    }

    public static function getInstance() : StoreFrontUsersStatisticsData {
        return StoreFrontUsersStatisticsData.instance;
    }

    public final NAME : String = "STOREFRONT_USERS_STATISTICS_NAME";
    public final NUMBEROFUSERS : String = "STOREFRONT_USERS_STATISTICS_NUMBER_OF_USERS";
}

