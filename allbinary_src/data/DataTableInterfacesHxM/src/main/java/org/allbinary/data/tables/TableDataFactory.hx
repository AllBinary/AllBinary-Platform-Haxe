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
package org.allbinary.data.tables;

import org.allbinary.string.CommonPhoneStrings;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class TableDataFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new TableDataFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : TableDataFactory;
    private static function get_instance() : TableDataFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : TableDataFactory
    #else
    private static final instance : TableDataFactory = new TableDataFactory()
    #end
    ;
    public static function getInstance() : TableDataFactory {
        return TableDataFactory.instance;
    }

    public final INTEGER_MAX_VALUE_STRING : String = Std.string(Integer.MAX_VALUE);
    public final ZERO_STRING : String = CommonPhoneStrings.getInstance().ZERO;
    public function new() {
    }
}

