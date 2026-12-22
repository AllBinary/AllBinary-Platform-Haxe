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
package org.allbinary.image;

import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ImageTypeUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_SINGLETON = new ImageTypeUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_SINGLETON : ImageTypeUtil;
    private static function get_SINGLETON() : ImageTypeUtil { ensureJavaStaticFields(); return jvalue_SINGLETON; }
    private static function set_SINGLETON(v : ImageTypeUtil) : ImageTypeUtil { ensureJavaStaticFields(); return jvalue_SINGLETON = v; }
    private static var SINGLETON(get, set) : ImageTypeUtil
    #else
    private static var SINGLETON : ImageTypeUtil = new ImageTypeUtil()
    #end
    ;
    public final PNG : String = "png";
    public final JPG : String = "jpg";
    public final GIF : String = "gif";
    private final list : BasicArrayList = new BasicArrayListD();
    public function new() {
        this.list.add(JPG);
        this.list.add(GIF);
        this.list.add(PNG);
    }

    public function isSupported(mediaFileType : String) : Bool {
        mediaFileType = mediaFileType.toLowerCase();
        {
            var index : Int = this.list.size() - 1;
            while (index >= 0) {
            var name : String = (cast this.list.get(index) : String);
            if (Reflect.compare(mediaFileType, name) == 0) {
                return true;
            }
                index--;
            }
        }
        return false;
    }

    public static function getInstance() : ImageTypeUtil {
        return ImageTypeUtil.SINGLETON;
    }

}

