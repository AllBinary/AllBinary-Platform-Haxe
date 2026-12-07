/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
package org.allbinary.graphics.form;

import org.allbinary.graphics.form.item.ABCustomItem;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ItemIndexDx {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ItemIndexDx();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ItemIndexDx;
    private static function get_instance() : ItemIndexDx { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ItemIndexDx
    #else
    private static final instance : ItemIndexDx = new ItemIndexDx()
    #end
    ;
    public static function getInstance() : ItemIndexDx {
        return ItemIndexDx.instance;
    }

    // throws Exception
    public function getDx(index : Int, item : ABCustomItem, dx : Int, dy : Int) : Int {
        return 0;
    }

    public function new() {
    }
}

