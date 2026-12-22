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
class CreditCardTypeFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new CreditCardTypeFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : CreditCardTypeFactory;
    private static function get_instance() : CreditCardTypeFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : CreditCardTypeFactory
    #else
    private static final instance : CreditCardTypeFactory = new CreditCardTypeFactory()
    #end
    ;
    public static function getInstance() : CreditCardTypeFactory {
        return CreditCardTypeFactory.instance;
    }

    public final VISA : CreditCardType = new CreditCardType("Visa");
    public final MASTERCARD : CreditCardType = new CreditCardType("MasterCard");
    public final DISCOVER : CreditCardType = new CreditCardType("Discover");
    public final AMERICANEXPRESS : CreditCardType = new CreditCardType("AMX");
    public function new() {
    }
}

