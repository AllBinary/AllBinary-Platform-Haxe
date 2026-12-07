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
package org.allbinary.logic.java.characters;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class CharacterSetData {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new CharacterSetData();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : CharacterSetData;
    private static function get_instance() : CharacterSetData { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : CharacterSetData
    #else
    private static final instance : CharacterSetData = new CharacterSetData()
    #end
    ;
    public static function getInstance() : CharacterSetData {
        return CharacterSetData.instance;
    }

    public function new() {
    }

    public final US_ASCII : String = "US-ASCII";
    public final ISO_8859_1 : String = "ISO-8859-1";
    public final UTF_8 : String = "UTF-8";
    public final UTF_16 : String = "UTF-16";
    public final UTF_16BE : String = "UTF-16BE";
    public final UTF_16LE : String = "UTF-16LE";
}

