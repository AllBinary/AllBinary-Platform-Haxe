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
package org.allbinary.business.user.commerce.money.payment.types;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class TenderTypeFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new TenderTypeFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : TenderTypeFactory;
    private static function get_instance() : TenderTypeFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : TenderTypeFactory
    #else
    private static final instance : TenderTypeFactory = new TenderTypeFactory()
    #end
    ;
    public static function getInstance() : TenderTypeFactory {
        return TenderTypeFactory.instance;
    }

    public final CREDITCARD : TenderType = new TenderType("Credit Card");
    public final CHECK : TenderType = new TenderType("Check");
    public final ACH : TenderType = new TenderType("Ach");
    public function new() {
    }
}

