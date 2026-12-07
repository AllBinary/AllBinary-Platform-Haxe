/*
 * 
 * To change this license header, choose License Headers in Project Properties. 
 * To change this template file, choose Tools | Templates 
 * and open the template in the editor.  
 */
// Generated Code Do Not Modify
package org.allbinary.game.multiplayer.layer;

import org.allbinary.logic.string.StringUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class RemoteInfo {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_REMOTE_INFO = new RemoteInfo(StringUtil.getInstance().EMPTY_STRING, -1, -1, RemoteInfo.NEW_PLAYER_ID);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public static final NEW_PLAYER_ID : Int = 0;
    #if cpp
    private static var jvalue_REMOTE_INFO : RemoteInfo;
    private static function get_REMOTE_INFO() : RemoteInfo { ensureJavaStaticFields(); return jvalue_REMOTE_INFO; }
    public static var REMOTE_INFO(get, never) : RemoteInfo
    #else
    public static final REMOTE_INFO : RemoteInfo = new RemoteInfo(StringUtil.getInstance().EMPTY_STRING, -1, -1, RemoteInfo.NEW_PLAYER_ID)
    #end
    ;
    public function new(username : String, actorSessionId : Int, playerInputId : Int, id : Int) {
    }

}

