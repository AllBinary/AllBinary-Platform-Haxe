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
package org.allbinary.logic.java.bool;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class BooleanFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new BooleanFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : BooleanFactory;
    private static function get_instance() : BooleanFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : BooleanFactory
    #else
    private static final instance : BooleanFactory = new BooleanFactory()
    #end
    ;
    public static function getInstance() : BooleanFactory {
        return BooleanFactory.instance;
    }

    public final TRUE : Null<Bool> = true;
    public final FALSE : Null<Bool> = false;
    public final TRUE_STRING : String;
    public final FALSE_STRING : String;
    public final YES : String = "yes";
    public final NO : String = "no";
    public function toStringb(bool : Bool) : String {
        if (bool) {
            return this.TRUE_STRING;
        } else {
            return this.FALSE_STRING;
        }
    }

    public function new() {
        this.TRUE_STRING = Std.string(this.TRUE);
        this.FALSE_STRING = Std.string(this.FALSE);
    }
}

