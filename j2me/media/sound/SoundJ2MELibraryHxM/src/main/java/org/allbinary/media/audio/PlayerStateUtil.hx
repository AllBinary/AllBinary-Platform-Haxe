/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
package org.allbinary.media.audio;

import javax.microedition.media.Player;
import org.allbinary.string.CommonStrings;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class PlayerStateUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new PlayerStateUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : PlayerStateUtil;
    private static function get_instance() : PlayerStateUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : PlayerStateUtil
    #else
    private static final instance : PlayerStateUtil = new PlayerStateUtil()
    #end
    ;
    public static function getInstance() : PlayerStateUtil {
        return PlayerStateUtil.instance;
    }

    private final commonStrings : CommonStrings = CommonStrings.getInstance();
    public final UNREALIZED : String = "UNREALIZED";
    public final REALIZED : String = "REALIZED";
    public final PREFETCHED : String = "PREFETCHED";
    public final STARTED : String = "STARTED";
    public final CLOSED : String = "CLOSED";
    public function convert(state : Int) : String {
        if (state == javax.microedition.media.Player.PlayerFields.UNREALIZED) {
            return this.UNREALIZED;
        } else if (state == javax.microedition.media.Player.PlayerFields.REALIZED) {
            return this.REALIZED;
        } else if (state == javax.microedition.media.Player.PlayerFields.PREFETCHED) {
            return this.PREFETCHED;
        } else if (state == javax.microedition.media.Player.PlayerFields.STARTED) {
            return this.STARTED;
        } else if (state == javax.microedition.media.Player.PlayerFields.CLOSED) {
            return this.CLOSED;
        }
        return this.commonStrings.UNKNOWN;
    }

    public function new() {
    }
}

