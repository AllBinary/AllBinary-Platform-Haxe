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
package org.allbinary.logic.java.character;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class CharArrayFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new CharArrayFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : CharArrayFactory;
    private static function get_instance() : CharArrayFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : CharArrayFactory
    #else
    private static final instance : CharArrayFactory = new CharArrayFactory()
    #end
    ;
    public static function getInstance() : CharArrayFactory {
        return CharArrayFactory.instance;
    }

    private final zeroCharArray : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    public function getZeroCharArray() : haxe.ds.Vector<Int> {
        return this.zeroCharArray;
    }

    public function new() {
    }
}

