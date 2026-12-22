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
package org.allbinary.input.media.image.capture;

import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.util.cache.AutomaticCacheInterface;
import org.allbinary.logic.util.cache.CacheInterface;
import org.allbinary.logic.util.cache.CacheInterfaceFactory;
import org.allbinary.logic.util.cache.CachePolicyFactory;
import org.allbinary.logic.util.cache.CacheTypeFactory;
import org.allbinary.string.CommonStrings;

class CapturedBufferedImagesCacheSingleton {
    public final logUtil : LogUtil = LogUtil.getInstance();
    private static var cacheInterface : AutomaticCacheInterface = null;
    public function new() {
    }

    public static function getInstance() : CacheInterface {
        return CapturedBufferedImagesCacheSingleton.cacheInterface;
    }

    #if cpp
    @:keep private static final jstaticBlock0 : Bool = runJstaticBlock0();
    private static function runJstaticBlock0() : Bool {
        final logUtil : LogUtil = LogUtil.getInstance();
        final commonStrings : CommonStrings = CommonStrings.getInstance();
        final STATIC_BLOCK : String = "Static Block";
        final instance : String = "CapturedBufferedImagesCacheSingleton";
        try {
            logUtil.putF(commonStrings.START, instance, STATIC_BLOCK);
            CapturedBufferedImagesCacheSingleton.cacheInterface = (cast CacheInterfaceFactory.getInstance((CacheTypeFactory.getInstance().SET), (CachePolicyFactory.getInstance().ONE_MINUTE_FIVE_MAX)) : AutomaticCacheInterface);
            logUtil.putF(commonStrings.END, instance, STATIC_BLOCK);
        } catch (e : haxe.Exception) {
            logUtil.put(commonStrings.EXCEPTION, instance, STATIC_BLOCK, e);
        }
        return true;
    }
    #else
    static function __init__() {
        final logUtil : LogUtil = LogUtil.getInstance();
        final commonStrings : CommonStrings = CommonStrings.getInstance();
        final STATIC_BLOCK : String = "Static Block";
        final instance : String = "CapturedBufferedImagesCacheSingleton";
        try {
            logUtil.putF(commonStrings.START, instance, STATIC_BLOCK);
            CapturedBufferedImagesCacheSingleton.cacheInterface = (cast CacheInterfaceFactory.getInstance((CacheTypeFactory.getInstance().SET), (CachePolicyFactory.getInstance().ONE_MINUTE_FIVE_MAX)) : AutomaticCacheInterface);
            logUtil.putF(commonStrings.END, instance, STATIC_BLOCK);
        } catch (e : haxe.Exception) {
            logUtil.put(commonStrings.EXCEPTION, instance, STATIC_BLOCK, e);
        }
    }
    #end
}

