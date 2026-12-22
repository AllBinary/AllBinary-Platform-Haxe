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
package org.allbinary.logic.communication.http.request;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class AbeHttpRequestInfoData {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new AbeHttpRequestInfoData();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : AbeHttpRequestInfoData;
    private static function get_instance() : AbeHttpRequestInfoData { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : AbeHttpRequestInfoData
    #else
    private static final instance : AbeHttpRequestInfoData = new AbeHttpRequestInfoData()
    #end
    ;
    public static function getInstance() : AbeHttpRequestInfoData {
        return AbeHttpRequestInfoData.instance;
    }

    public function new() {
    }

    public final HTTP_USER_AGENT : String = "HTTP_USER_AGENT";
    public final REMOTE_ADDRESS : String = "REMOTE_ADDRESS";
    public final REMOTE_HOST : String = "REMOTE_HOST";
    public final REMOTE_HOST_BY_ADDRESS : String = "REMOTE_HOST_BY_ADDRESS";
    public final REMOTE_PORT : String = "REMOTE_PORT";
    public final REQUEST_FILE_PATH : String = "REQUEST_FILE_PATH";
}

