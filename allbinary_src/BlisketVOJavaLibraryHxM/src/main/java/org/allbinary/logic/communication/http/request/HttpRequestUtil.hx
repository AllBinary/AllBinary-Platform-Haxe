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

import org.allbinary.logic.io.path.AbPathData;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class HttpRequestUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new HttpRequestUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : HttpRequestUtil;
    private static function get_instance() : HttpRequestUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : HttpRequestUtil
    #else
    private static final instance : HttpRequestUtil = new HttpRequestUtil()
    #end
    ;
    public static function getInstance() : HttpRequestUtil {
        return HttpRequestUtil.instance;
    }

    public function new() {
    }

    public function getLastSeparatorIndex(requestPath : String) : Int {
        var beginIndex : Int = requestPath.lastIndexOf(jre.lang.JavaString.text(AbPathData.getInstance().SEPARATOR));
        if (beginIndex < 0) {
            beginIndex = requestPath.lastIndexOf("\\");
        }
        return beginIndex;
    }

    // throws Exception
    public function generateFileName(requestPath : String) : String {
        var beginIndex : Int = this.getLastSeparatorIndex(requestPath);
        if (beginIndex < 0) {
            return requestPath;
        } else {
            return requestPath.substring(beginIndex + 1);
        }
    }

}

