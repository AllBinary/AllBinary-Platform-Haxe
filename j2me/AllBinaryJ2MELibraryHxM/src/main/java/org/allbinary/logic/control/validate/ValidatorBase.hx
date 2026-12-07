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
package org.allbinary.logic.control.validate;

import org.allbinary.logic.StdUtil;
import org.allbinary.logic.java.bool.BooleanFactory;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListUtil;
import org.allbinary.util.ABHashtable;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ValidatorBase implements ValidatorBaseInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ValidatorBase();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ValidatorBase;
    private static function get_instance() : ValidatorBase { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ValidatorBase
    #else
    private static final instance : ValidatorBase = new ValidatorBase()
    #end
    ;
    public static function getInstance() : ValidatorBase {
        return ValidatorBase.instance;
    }

    public function new() {
    }

    public function isValid() : Null<Bool> {
        return BooleanFactory.getInstance().TRUE;
    }

    public function validationInfo() : String {
        return StringUtil.getInstance().EMPTY_STRING;
    }

    public function toHashtable() : ABHashtable<Any, Any> {
        return StdUtil.getInstance().NULL_TABLE;
    }

    public function toList() : BasicArrayList {
        return BasicArrayListUtil.getInstance().getImmutableInstance();
    }

}

