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
package org.allbinary.logic.util.visitor;

import org.allbinary.logic.NullUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class Visitor implements VisitorInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new Visitor();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : Visitor;
    private static function get_instance() : Visitor { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : Visitor
    #else
    private static final instance : Visitor = new Visitor()
    #end
    ;
    public final nullUtil : NullUtil = NullUtil.getInstance();
    public function visit(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            return this.visit_Any(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: visit");
    }

    public function visit_Any(anyType : Any) : Any {
        return this.nullUtil.NULL_OBJECT;
    }

    public static function getInstance() : Visitor {
        return Visitor.instance;
    }

    public function new() {
    }
}

