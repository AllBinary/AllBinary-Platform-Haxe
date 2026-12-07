/*
 * 
 * To change this license header, choose License Headers in Project Properties. 
 * To change this template file, choose Tools | Templates 
 * and open the template in the editor.  
 */
// Generated Code Do Not Modify
package org.allbinary.logic.system.security.licensing;

import org.allbinary.logic.string.StringUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class InApplicationPurchaseFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new InApplicationPurchaseFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : InApplicationPurchaseFactory;
    private static function get_instance() : InApplicationPurchaseFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : InApplicationPurchaseFactory
    #else
    private static final instance : InApplicationPurchaseFactory = new InApplicationPurchaseFactory()
    #end
    ;
    public static function getInstance() : InApplicationPurchaseFactory {
        return InApplicationPurchaseFactory.instance;
    }

    public function new() {
    }

    public function init(anyType : Any, stateObject : Any) : Void {
    }

    public function onCreate(anyType : Any, stateObject : Any) : Void {
    }

    public function onStart() : Void {
    }

    public function onResult(requestCode : Int, resultCode : Int, data : Any) : Void {
    }

    public function onSaveState(anyType : Any) : Void {
    }

    public function onStop() : Void {
    }

    public function onDestroy() : Void {
    }

    public function purchase(lockableFeature : LockableFeature) : Void {
    }

    public function isPurchased(lockableFeature : LockableFeature) : Bool {
        return false;
    }

    public function add(lockableFeature : LockableFeature) : Void {
    }

    public function getUserName() : String {
        return StringUtil.getInstance().EMPTY_STRING;
    }

    public function isEnabled() : Bool {
        return false;
    }

}

