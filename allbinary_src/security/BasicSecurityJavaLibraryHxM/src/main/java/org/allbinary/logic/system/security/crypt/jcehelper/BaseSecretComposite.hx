/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
package org.allbinary.logic.system.security.crypt.jcehelper;

import org.allbinary.logic.NullUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class BaseSecretComposite {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_SECRET_COMPOSITE = new BaseSecretComposite();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_SECRET_COMPOSITE : BaseSecretComposite;
    private static function get_NULL_SECRET_COMPOSITE() : BaseSecretComposite { ensureJavaStaticFields(); return jvalue_NULL_SECRET_COMPOSITE; }
    public static var NULL_SECRET_COMPOSITE(get, never) : BaseSecretComposite
    #else
    public static final NULL_SECRET_COMPOSITE : BaseSecretComposite = new BaseSecretComposite()
    #end
    ;
    // throws Exception
    public function encrypt(array : haxe.ds.Vector<Int>) : haxe.ds.Vector<Int> {
        return NullUtil.getInstance().NULL_BYTE_ARRAY;
    }

    // throws Exception
    public function decrypt(array : haxe.ds.Vector<Int>) : haxe.ds.Vector<Int> {
        return NullUtil.getInstance().NULL_BYTE_ARRAY;
    }

    public function new() {
    }
}

