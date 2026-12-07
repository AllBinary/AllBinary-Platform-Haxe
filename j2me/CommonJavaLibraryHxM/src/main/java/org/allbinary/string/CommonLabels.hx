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
package org.allbinary.string;

//import jsinterop.annotations.JsType;
//import jsinterop.annotations.JsMethod;
//import jsinterop.annotations.JsProperty;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class CommonLabels {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new CommonLabels();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : CommonLabels;
    private static function get_instance() : CommonLabels { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : CommonLabels
    #else
    private static final instance : CommonLabels = new CommonLabels()
    #end
    ;
    public static function getInstance() : CommonLabels {
        return CommonLabels.instance;
    }

    public final WIDTH_LABEL : String = " Width: ";
    public final HEIGHT_LABEL : String = " Height: ";
    public final END_LABEL : String = "End: ";
    public final TOTAL_LABEL : String = "Total: ";
    public final INDEX_LABEL : String = "index: ";
    public final START_LABEL : String = "Start: ";
    public final COMMAND_LABEL : String = "Command: ";
    public final NAME_LABEL : String = "Name: ";
    public final START : String;
    public final ELAPSED : String = " Elapsed: ";
    public final CURRENT : String = " Current: ";
    public final NEXT : String = "Next";
    public final ITEM_LABEL : String = "Item: ";
    public final RESULT_ : String = "Result: ";
    public final COLON_SEP : String = ": ";
    public function new() {
        this.START = this.START_LABEL;
    }
}

