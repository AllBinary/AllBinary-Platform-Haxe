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
package org.allbinary.graphics.opengles.shader;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class ShaderStrings {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ShaderStrings();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ShaderStrings;
    private static function get_instance() : ShaderStrings { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ShaderStrings
    #else
    private static final instance : ShaderStrings = new ShaderStrings()
    #end
    ;
    public static function getInstance() : ShaderStrings {
        return ShaderStrings.instance;
    }

    public final NO_PROGRAM_HANDLE : String = "No program handle";
    public final UNIFORM_BLOCK_HANDLE : String = "Uniform Block Handle: ";
    public final UNIFORM_HANDLE : String = "Uniform Handle: ";
    public final UNIFORM_ATTRIBUTE_HANDLE : String = "Uniform Attribute Handle: ";
    public function new() {
    }
}

