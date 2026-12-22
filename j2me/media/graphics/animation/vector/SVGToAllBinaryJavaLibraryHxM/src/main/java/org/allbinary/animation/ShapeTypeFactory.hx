/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
package org.allbinary.animation;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class ShapeTypeFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ShapeTypeFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ShapeTypeFactory;
    private static function get_instance() : ShapeTypeFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ShapeTypeFactory
    #else
    private static final instance : ShapeTypeFactory = new ShapeTypeFactory()
    #end
    ;
    public static function getInstance() : ShapeTypeFactory {
        return ShapeTypeFactory.instance;
    }

    public final KEY_LINE : String = "line";
    public final KEY_CIRCLE : String = "circle";
    public final KEY_RECTANGLE : String = "rectangle";
    public final KEY_RECT : String = "rect";
    public final LINE : ShapeType;
    public final CIRCLE : ShapeType;
    public final RECTANGLE : ShapeType;
    public function new() {
        this.LINE = new ShapeType(this.KEY_LINE);
        this.CIRCLE = new ShapeType(this.KEY_CIRCLE);
        this.RECTANGLE = new ShapeType(this.KEY_RECTANGLE);
    }

}

