/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
package org.allbinary.game.input;

import org.allbinary.logic.util.visitor.Visitor;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class SelectAdvancedRTSLayerVisitorFactory implements SelectRTSLayerVisitorFactoryInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new SelectAdvancedRTSLayerVisitorFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : SelectAdvancedRTSLayerVisitorFactory;
    private static function get_instance() : SelectAdvancedRTSLayerVisitorFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : SelectAdvancedRTSLayerVisitorFactory
    #else
    private static final instance : SelectAdvancedRTSLayerVisitorFactory = new SelectAdvancedRTSLayerVisitorFactory()
    #end
    ;
    public static function getInstance() : SelectAdvancedRTSLayerVisitorFactory {
        return SelectAdvancedRTSLayerVisitorFactory.instance;
    }

    public function new() {
    }

    public function create(selectedRTSLayersPlayerGameInput : SelectedRTSLayersPlayerGameInput) : Visitor {
        return new SelectAdvancedRTSLayerVisitor(selectedRTSLayersPlayerGameInput);
    }

}

