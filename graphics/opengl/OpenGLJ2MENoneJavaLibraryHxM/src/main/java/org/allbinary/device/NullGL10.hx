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
package org.allbinary.device;

import javax.microedition.khronos.opengles.GL10;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class NullGL10 implements GL10 {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_GL10 = new NullGL10();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_GL10 : NullGL10;
    private static function get_NULL_GL10() : NullGL10 { ensureJavaStaticFields(); return jvalue_NULL_GL10; }
    public static var NULL_GL10(get, never) : NullGL10
    #else
    public static final NULL_GL10 : NullGL10 = new NullGL10()
    #end
    ;
    public function new() {
    }
}

