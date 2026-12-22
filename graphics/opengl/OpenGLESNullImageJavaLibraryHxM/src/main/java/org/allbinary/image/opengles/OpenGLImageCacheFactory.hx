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
package org.allbinary.image.opengles;

import org.allbinary.image.ImageCache;

//OpenGLESNullImageJavaLibrary
#if cpp
@:cppFileCode('#include <mutex>')
#end
class OpenGLImageCacheFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_IMAGE_CACHE = ImageCache.NULL_IMAGE_CACHE;
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_IMAGE_CACHE : ImageCache;
    private static function get_IMAGE_CACHE() : ImageCache { ensureJavaStaticFields(); return jvalue_IMAGE_CACHE; }
    private static function set_IMAGE_CACHE(v : ImageCache) : ImageCache { ensureJavaStaticFields(); return jvalue_IMAGE_CACHE = v; }
    private static var IMAGE_CACHE(get, set) : ImageCache
    #else
    private static var IMAGE_CACHE : ImageCache = ImageCache.NULL_IMAGE_CACHE
    #end
    ;
    public static function getInstance() : ImageCache {
        return OpenGLImageCacheFactory.IMAGE_CACHE;
    }

    public static function init() : Void {
        if (OpenGLImageCacheFactory.IMAGE_CACHE == null) {
        }
    }

    public function new() {
    }
}

