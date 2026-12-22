/*
 * 
 * To change this license header, choose License Headers in Project Properties. 
 * To change this template file, choose Tools | Templates 
 * and open the template in the editor.  
 */
// Generated Code Do Not Modify
package org.allbinary.input.automation.actions.script;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class JTreeInterfaceFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new JTreeInterfaceFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : JTreeInterfaceFactory;
    private static function get_instance() : JTreeInterfaceFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : JTreeInterfaceFactory
    #else
    private static final instance : JTreeInterfaceFactory = new JTreeInterfaceFactory()
    #end
    ;
    public static function getInstance() : JTreeInterfaceFactory {
        return JTreeInterfaceFactory.instance;
    }

    private var jTreeInterface : JTreeInterface = null;
    public function set(jTreeInterface : JTreeInterface) : Void {
        this.jTreeInterface = jTreeInterface;
    }

    public function getJTreeInterface() : JTreeInterface {
        return this.jTreeInterface;
    }

    public function new() {
    }
}

