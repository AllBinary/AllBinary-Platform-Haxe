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
package org.allbinary.graphics;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class ItemColorFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ItemColorFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ItemColorFactory;
    private static function get_instance() : ItemColorFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ItemColorFactory
    #else
    private static final instance : ItemColorFactory = new ItemColorFactory()
    #end
    ;
    public static function getInstance() : ItemColorFactory {
        return ItemColorFactory.instance;
    }

    public var INVERT_PAINT : Int = 0xFF000000;
    public var PAINT : Int = 0xFFe07718;
    public var TEXT_FIELD_NO_FOCUS : Int = 0x7F7F7F;
    public function new() {
    }
}

