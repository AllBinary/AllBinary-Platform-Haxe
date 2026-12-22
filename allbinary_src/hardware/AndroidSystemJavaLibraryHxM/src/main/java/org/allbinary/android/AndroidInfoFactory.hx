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
package org.allbinary.android;

import android.os.Build;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class AndroidInfoFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new AndroidInfoFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : AndroidInfoFactory;
    private static function get_instance() : AndroidInfoFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : AndroidInfoFactory
    #else
    private static final instance : AndroidInfoFactory = new AndroidInfoFactory()
    #end
    ;
    public static function getInstance() : AndroidInfoFactory {
        return AndroidInfoFactory.instance;
    }

    private final version : Int = jre.lang.Integer.parseInt(Build.VERSION.SDK);
    public function getVersion() : Int {
        return this.version;
    }

    public function new() {
    }
}

