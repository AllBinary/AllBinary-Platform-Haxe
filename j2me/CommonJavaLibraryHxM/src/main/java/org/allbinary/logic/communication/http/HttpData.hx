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
package org.allbinary.logic.communication.http;

import org.allbinary.string.CommonSeps;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class HttpData {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new HttpData();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : HttpData;
    private static function get_instance() : HttpData { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : HttpData
    #else
    private static final instance : HttpData = new HttpData()
    #end
    ;
    public static function getInstance() : HttpData {
        return HttpData.instance;
    }

    public final EQUALS : String;
    public final PARAM_SEP : String;
    public final URL_PARAM_SEP : String;
    public final URL_LABEL : String = "Url: ";
    public function new() {
        final commonSeps : CommonSeps = CommonSeps.getInstance();
        this.EQUALS = commonSeps.EQUALS;
        this.PARAM_SEP = commonSeps.AMPERSAND;
        this.URL_PARAM_SEP = commonSeps.QUESTION;
    }

}

