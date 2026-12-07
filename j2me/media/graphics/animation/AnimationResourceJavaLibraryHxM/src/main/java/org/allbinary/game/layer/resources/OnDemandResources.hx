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
package org.allbinary.game.layer.resources;

import org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory;
import org.allbinary.image.ImageCache;
import org.allbinary.logic.communication.log.LogUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class OnDemandResources {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_ON_DEMAND_RESOURCES = new OnDemandResources();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_ON_DEMAND_RESOURCES : OnDemandResources;
    private static function get_NULL_ON_DEMAND_RESOURCES() : OnDemandResources { ensureJavaStaticFields(); return jvalue_NULL_ON_DEMAND_RESOURCES; }
    public static var NULL_ON_DEMAND_RESOURCES(get, never) : OnDemandResources
    #else
    public static final NULL_ON_DEMAND_RESOURCES : OnDemandResources = new OnDemandResources()
    #end
    ;
    public final logUtil : LogUtil = LogUtil.getInstance();
    public function new() {
    }

    // throws Exception
    public function waitFor() : Void {
    }

    // throws Exception
    public function init() : Void {
    }

    // throws Exception
    public function initAt(imageCache : ImageCache, resourceAnimationInterfaceFactoryInterfaceFactory : BaseResourceAnimationInterfaceFactoryInterfaceFactory, portion : Int, loadingString : String, index : Int) : Int {
        return 0;
    }

}

