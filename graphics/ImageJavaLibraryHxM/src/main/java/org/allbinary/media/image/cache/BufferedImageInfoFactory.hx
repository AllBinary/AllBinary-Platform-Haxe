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
package org.allbinary.media.image.cache;

import jre.util.HashMap;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.string.StringMaker;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class BufferedImageInfoFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_hashMap = StdUtil.getInstance().createHashMap();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_hashMap : HashMap<Dynamic, Dynamic>;
    private static function get_hashMap() : HashMap<Dynamic, Dynamic> { ensureJavaStaticFields(); return jvalue_hashMap; }
    private static function set_hashMap(v : HashMap<Dynamic, Dynamic>) : HashMap<Dynamic, Dynamic> { ensureJavaStaticFields(); return jvalue_hashMap = v; }
    private static var hashMap(get, set) : HashMap<Dynamic, Dynamic>
    #else
    private static var hashMap : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap()
    #end
    ;
    public function new() {
    }

    public static function getInstance(width : Int, height : Int, type : Int) : BufferedImageInfo {
        var stringbuffer : StringMaker = new StringMaker();
        stringbuffer.appendint(width);
        stringbuffer.appendint(height);
        stringbuffer.appendint(type);
        var key : String = Std.string(stringbuffer);
        var bufferedImageInfo : BufferedImageInfo = (cast BufferedImageInfoFactory.hashMap.get(key) : BufferedImageInfo);
        if (bufferedImageInfo == null) {
            bufferedImageInfo = new BufferedImageInfo(width, height, type);
            BufferedImageInfoFactory.hashMap.put(key, bufferedImageInfo);
        }
        return bufferedImageInfo;
    }

}

