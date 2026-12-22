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
package org.allbinary.logic.visual.dhtml.html.input;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class HtmlInputData {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new HtmlInputData();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : HtmlInputData;
    private static function get_instance() : HtmlInputData { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : HtmlInputData
    #else
    private static final instance : HtmlInputData = new HtmlInputData()
    #end
    ;
    public static function getInstance() : HtmlInputData {
        return HtmlInputData.instance;
    }

    public final TEXT : String = "text";
    public final RADIO : String = "radio";
    public final CHECKBOX : String = "checkbox";
    public final HIDDEN : String = "hidden";
    public final IMAGE : String = "image";
    public final PASSWORD : String = "password";
    public final RESET : String = "reset";
    public final SUBMIT : String = "submit";
    public final TYPES : haxe.ds.Vector<String>;
    public function new() {
        this.TYPES = haxe.ds.Vector.fromArrayCopy(([this.TEXT, this.RADIO, this.CHECKBOX, this.HIDDEN, this.IMAGE, this.PASSWORD, this.RADIO, this.RESET, this.SUBMIT] : Array<String>));
    }
}

