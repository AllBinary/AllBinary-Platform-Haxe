/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
package org.allbinary.game.input.form;

import org.allbinary.game.identification.BasicGroupFactory;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class NullRTSFormInputFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_SINGLETON = new RTSFormInput(BasicGroupFactory.getInstance().NONE_ARRAY);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_SINGLETON : RTSFormInput;
    private static function get_SINGLETON() : RTSFormInput { ensureJavaStaticFields(); return jvalue_SINGLETON; }
    private static var SINGLETON(get, never) : RTSFormInput
    #else
    private static final SINGLETON : RTSFormInput = new RTSFormInput(BasicGroupFactory.getInstance().NONE_ARRAY)
    #end
    ;
    public static function getInstance() : RTSFormInput {
        return NullRTSFormInputFactory.SINGLETON;
    }

    public function new() {
    }
}

