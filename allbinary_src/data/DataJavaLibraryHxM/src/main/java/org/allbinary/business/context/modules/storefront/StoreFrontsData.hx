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
package org.allbinary.business.context.modules.storefront;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class StoreFrontsData {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new StoreFrontsData();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : StoreFrontsData;
    private static function get_instance() : StoreFrontsData { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : StoreFrontsData
    #else
    private static final instance : StoreFrontsData = new StoreFrontsData()
    #end
    ;
    public static function getInstance() : StoreFrontsData {
        return StoreFrontsData.instance;
    }

    public final TYPE : String = "STOREFRONTS_TYPE";
    public final RETAIL : String = "STOREFRONTS_RETAIL";
    public final SUBSCRIPTION : String = "STOREFRONTS_SUBSCRIPTION";
    public final AUCTION : String = "STOREFRONTS_AUCTION";
    public final NEWS : String = "STOREFRONTS_NEWS";
    public final BLOG : String = "STOREFRONTS_BLOG";
    public final FORUM : String = "STOREFRONTS_FORUM";
    public function new() {
    }
}

