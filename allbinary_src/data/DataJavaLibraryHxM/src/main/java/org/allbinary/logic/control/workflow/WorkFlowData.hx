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
package org.allbinary.logic.control.workflow;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class WorkFlowData {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new WorkFlowData();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : WorkFlowData;
    private static function get_instance() : WorkFlowData { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : WorkFlowData
    #else
    private static final instance : WorkFlowData = new WorkFlowData()
    #end
    ;
    public static function getInstance() : WorkFlowData {
        return WorkFlowData.instance;
    }

    public function new() {
    }

    public var WORKFLOWS : String = "WORKFLOWS";
    public var WORKFLOW : String = "WORKFLOW";
    public var NAME : String = "WORKFLOW_NAME";
    public var DATA : String = "WORKFLOW_DATA";
}

