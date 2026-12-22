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
package org.allbinary.logic.visual.dhtml.html.table;

import org.allbinary.string.CommonStrings;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class HtmlTableData {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new HtmlTableData();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : HtmlTableData;
    private static function get_instance() : HtmlTableData { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : HtmlTableData
    #else
    private static final instance : HtmlTableData = new HtmlTableData()
    #end
    ;
    public static function getInstance() : HtmlTableData {
        return HtmlTableData.instance;
    }

    public final LEFT : String = CommonStrings.getInstance().LEFT;
    public final RIGHT : String = CommonStrings.getInstance().RIGHT;
    public final NONE : String = "none";
    public final TOP : String = "top";
    public final BOTTOM : String = "bottom";
    public final TOPBOT : String = "topbot";
    public final SIDES : String = "sides";
    public final ALL : String = "all";
    public final BORDERED : String = "border";
    public final BASIC : String = "basic";
    public final ROWS : String = "rows";
    public final FRAMES : haxe.ds.Vector<String>;
    public function new() {
        this.FRAMES = haxe.ds.Vector.fromArrayCopy(([this.NONE, this.TOP, this.BOTTOM, this.TOPBOT, this.SIDES, this.ALL, this.BORDERED] : Array<String>));
    }
}

