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

import org.allbinary.TsUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringValidationUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class BooleanUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new BooleanUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : BooleanUtil;
    private static function get_instance() : BooleanUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : BooleanUtil
    #else
    private static final instance : BooleanUtil = new BooleanUtil()
    #end
    ;
    public static function getInstance() : BooleanUtil {
        return BooleanUtil.instance;
    }

    private final tsUtil : TsUtil = TsUtil.getInstance();
    public function new() {
    }

    // throws Exception
    public function getFromString(booleanString : String) : Bool {
        final stringValidationUtil : StringValidationUtil = StringValidationUtil.getInstance();
        final booleanFactory : BooleanFactory = BooleanFactory.getInstance();
        if (stringValidationUtil.isEmpty(booleanString)) {
            return false;
        }
        final booleanStringLowerCase : String = booleanString.toLowerCase();
        if (this.tsUtil.compareTo(booleanStringLowerCase, booleanFactory.TRUE_STRING) == 0) {
            return true;
        } else if (this.tsUtil.compareTo(booleanStringLowerCase, booleanFactory.FALSE_STRING) == 0) {
            return false;
        } else {
            throw new jre.lang.JavaException("Invalid booleanString - Must be true or false");
        }
    }

    // throws Exception
    public function isStringBoolean(booleanString : String) : Bool {
        final booleanFactory : BooleanFactory = BooleanFactory.getInstance();
        final booleanStringLowerCase : String = booleanString.toLowerCase();
        if (Reflect.compare(booleanStringLowerCase, booleanFactory.TRUE_STRING) == 0 || Reflect.compare(booleanStringLowerCase, booleanFactory.FALSE_STRING) == 0) {
            return true;
        }
        return false;
    }

    public function toStringFromBooleanArray(booleanArray : haxe.ds.Vector<Bool>) : String {
        final stringMaker : StringMaker = new StringMaker();
        final size : Int = booleanArray.length;
        for (index in 0...size) {
            stringMaker.appendboolean(booleanArray[index]);
        }
        return Std.string(stringMaker);
    }

}

