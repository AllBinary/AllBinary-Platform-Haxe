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
package org.allbinary.logic.util.cache;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class CachePolicyFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new CachePolicyFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : CachePolicyFactory;
    private static function get_instance() : CachePolicyFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : CachePolicyFactory
    #else
    private static final instance : CachePolicyFactory = new CachePolicyFactory()
    #end
    ;
    public static function getInstance() : CachePolicyFactory {
        return CachePolicyFactory.instance;
    }

    public final NAME : String = "lru";
    public var MAX_TIME_THOUSAND_MAX : CachePolicy;
    public var THIRTY_MINUTES_TEN_THOUSAND_MAX : CachePolicy;
    public var THIRTY_MINUTES_FIFTY_THOUSAND_MAX : CachePolicy;
    public var ONE_MINUTE_FIVE_MAX : CachePolicy;
    public var ONE_MINUTE_TEN_MAX : CachePolicy;
    public var ONE_MINUTE_ONE_HUNDRED_MAX : CachePolicy;
    public function new() {
        this.MAX_TIME_THOUSAND_MAX = new CachePolicy(this.NAME, Long.MAX_VALUE, 1000);
        this.THIRTY_MINUTES_TEN_THOUSAND_MAX = new CachePolicy(this.NAME, 1000 * 60 * 30, 10000);
        this.THIRTY_MINUTES_FIFTY_THOUSAND_MAX = new CachePolicy(this.NAME, 1000 * 60 * 30, 100000);
        this.ONE_MINUTE_FIVE_MAX = new CachePolicy(this.NAME, 1000 * 60 * 1, 5);
        this.ONE_MINUTE_TEN_MAX = new CachePolicy(this.NAME, 1000 * 60 * 1, 10);
        this.ONE_MINUTE_ONE_HUNDRED_MAX = new CachePolicy(this.NAME, 1000 * 60 * 1, 100);
    }
}

