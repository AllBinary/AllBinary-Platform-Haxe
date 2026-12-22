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
package org.allbinary.business.user.commerce.money.payment.gateway;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class PaymentGatewayData {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_ID = new PaymentGatewayData("PAYMENTGATEWAY_ID");
            jvalue_NAME = new PaymentGatewayData("PAYMENTGATEWAY_NAME");
            jvalue_VALUE = new PaymentGatewayData("PAYMENTGATEWAY_VALUE");
            jvalue_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE = new PaymentGatewayData("PAYMENTGATEWAY_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE");
            jvalue_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE = new PaymentGatewayData("PAYMENTGATEWAY_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE");
            jvalue_MODE = new PaymentGatewayData("MODE");
            jvalue_SERVERPROTOCOL = new PaymentGatewayData("SERVERPROTOCOL");
            jvalue_SERVER = new PaymentGatewayData("SERVER");
            jvalue_SERVERPORT = new PaymentGatewayData("SERVERPORT");
            jvalue_SERVERPATH = new PaymentGatewayData("SERVERPATH");
            jvalue_TESTPROTOCOL = new PaymentGatewayData("TESTSERVERPROTOCOL");
            jvalue_TESTSERVER = new PaymentGatewayData("TESTSERVER");
            jvalue_TESTPORT = new PaymentGatewayData("TESTPORT");
            jvalue_TESTPATH = new PaymentGatewayData("TESTSERVERPATH");
            jvalue_TIMEOUT = new PaymentGatewayData("TIMEOUT");
            jvalue_PROXYPROTOCOL = new PaymentGatewayData("PROXYPROTOCOL");
            jvalue_PROXYSERVER = new PaymentGatewayData("PROXYSERVER");
            jvalue_PROXYPATH = new PaymentGatewayData("PROXYPATH");
            jvalue_PROXYUSERNAME = new PaymentGatewayData("PROXYUSERNAME");
            jvalue_PROXYPASSWORD = new PaymentGatewayData("PROXYPASSWORD");
            jvalue_PROXYPORT = new PaymentGatewayData("PROXYPORT");
            jvalue_PROXYTIMEOUT = new PaymentGatewayData("PROXYTIMEOUT");
            jvalue_SPECIAL1 = new PaymentGatewayData("SPECIAL1");
            jvalue_SPECIAL2 = new PaymentGatewayData("SPECIAL2");
            jvalue_SPECIAL3 = new PaymentGatewayData("SPECIAL3");
            jvalue_SPECIAL4 = new PaymentGatewayData("SPECIAL4");
            jvalue_SPECIAL5 = new PaymentGatewayData("SPECIAL5");
            jvalue_SPECIAL6 = new PaymentGatewayData("SPECIAL6");
            jvalue_SPECIAL7 = new PaymentGatewayData("SPECIAL7");
            jvalue_SPECIAL8 = new PaymentGatewayData("SPECIAL8");
            jvalue_SPECIAL9 = new PaymentGatewayData("SPECIAL9");
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public static final CRYPTNUM : Int = 5;
    private var key : String;
    #if cpp
    private static var jvalue_ID : PaymentGatewayData;
    private static function get_ID() : PaymentGatewayData { ensureJavaStaticFields(); return jvalue_ID; }
    public static var ID(get, never) : PaymentGatewayData
    #else
    public static final ID : PaymentGatewayData = new PaymentGatewayData("PAYMENTGATEWAY_ID")
    #end
    ;
    #if cpp
    private static var jvalue_NAME : PaymentGatewayData;
    private static function get_NAME() : PaymentGatewayData { ensureJavaStaticFields(); return jvalue_NAME; }
    public static var NAME(get, never) : PaymentGatewayData
    #else
    public static final NAME : PaymentGatewayData = new PaymentGatewayData("PAYMENTGATEWAY_NAME")
    #end
    ;
    #if cpp
    private static var jvalue_VALUE : PaymentGatewayData;
    private static function get_VALUE() : PaymentGatewayData { ensureJavaStaticFields(); return jvalue_VALUE; }
    public static var VALUE(get, never) : PaymentGatewayData
    #else
    public static final VALUE : PaymentGatewayData = new PaymentGatewayData("PAYMENTGATEWAY_VALUE")
    #end
    ;
    #if cpp
    private static var jvalue_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE : PaymentGatewayData;
    private static function get_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE() : PaymentGatewayData { ensureJavaStaticFields(); return jvalue_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE; }
    public static var PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE(get, never) : PaymentGatewayData
    #else
    public static final PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE : PaymentGatewayData = new PaymentGatewayData("PAYMENTGATEWAY_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE")
    #end
    ;
    #if cpp
    private static var jvalue_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE : PaymentGatewayData;
    private static function get_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE() : PaymentGatewayData { ensureJavaStaticFields(); return jvalue_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE; }
    public static var PAYMENTPROCESSORINTERFACEFACTORYINTERFACE(get, never) : PaymentGatewayData
    #else
    public static final PAYMENTPROCESSORINTERFACEFACTORYINTERFACE : PaymentGatewayData = new PaymentGatewayData("PAYMENTGATEWAY_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE")
    #end
    ;
    #if cpp
    private static var jvalue_MODE : PaymentGatewayData;
    private static function get_MODE() : PaymentGatewayData { ensureJavaStaticFields(); return jvalue_MODE; }
    public static var MODE(get, never) : PaymentGatewayData
    #else
    public static final MODE : PaymentGatewayData = new PaymentGatewayData("MODE")
    #end
    ;
    #if cpp
    private static var jvalue_SERVERPROTOCOL : PaymentGatewayData;
    private static function get_SERVERPROTOCOL() : PaymentGatewayData { ensureJavaStaticFields(); return jvalue_SERVERPROTOCOL; }
    public static var SERVERPROTOCOL(get, never) : PaymentGatewayData
    #else
    public static final SERVERPROTOCOL : PaymentGatewayData = new PaymentGatewayData("SERVERPROTOCOL")
    #end
    ;
    #if cpp
    private static var jvalue_SERVER : PaymentGatewayData;
    private static function get_SERVER() : PaymentGatewayData { ensureJavaStaticFields(); return jvalue_SERVER; }
    public static var SERVER(get, never) : PaymentGatewayData
    #else
    public static final SERVER : PaymentGatewayData = new PaymentGatewayData("SERVER")
    #end
    ;
    #if cpp
    private static var jvalue_SERVERPORT : PaymentGatewayData;
    private static function get_SERVERPORT() : PaymentGatewayData { ensureJavaStaticFields(); return jvalue_SERVERPORT; }
    public static var SERVERPORT(get, never) : PaymentGatewayData
    #else
    public static final SERVERPORT : PaymentGatewayData = new PaymentGatewayData("SERVERPORT")
    #end
    ;
    #if cpp
    private static var jvalue_SERVERPATH : PaymentGatewayData;
    private static function get_SERVERPATH() : PaymentGatewayData { ensureJavaStaticFields(); return jvalue_SERVERPATH; }
    public static var SERVERPATH(get, never) : PaymentGatewayData
    #else
    public static final SERVERPATH : PaymentGatewayData = new PaymentGatewayData("SERVERPATH")
    #end
    ;
    #if cpp
    private static var jvalue_TESTPROTOCOL : PaymentGatewayData;
    private static function get_TESTPROTOCOL() : PaymentGatewayData { ensureJavaStaticFields(); return jvalue_TESTPROTOCOL; }
    public static var TESTPROTOCOL(get, never) : PaymentGatewayData
    #else
    public static final TESTPROTOCOL : PaymentGatewayData = new PaymentGatewayData("TESTSERVERPROTOCOL")
    #end
    ;
    #if cpp
    private static var jvalue_TESTSERVER : PaymentGatewayData;
    private static function get_TESTSERVER() : PaymentGatewayData { ensureJavaStaticFields(); return jvalue_TESTSERVER; }
    public static var TESTSERVER(get, never) : PaymentGatewayData
    #else
    public static final TESTSERVER : PaymentGatewayData = new PaymentGatewayData("TESTSERVER")
    #end
    ;
    #if cpp
    private static var jvalue_TESTPORT : PaymentGatewayData;
    private static function get_TESTPORT() : PaymentGatewayData { ensureJavaStaticFields(); return jvalue_TESTPORT; }
    public static var TESTPORT(get, never) : PaymentGatewayData
    #else
    public static final TESTPORT : PaymentGatewayData = new PaymentGatewayData("TESTPORT")
    #end
    ;
    #if cpp
    private static var jvalue_TESTPATH : PaymentGatewayData;
    private static function get_TESTPATH() : PaymentGatewayData { ensureJavaStaticFields(); return jvalue_TESTPATH; }
    public static var TESTPATH(get, never) : PaymentGatewayData
    #else
    public static final TESTPATH : PaymentGatewayData = new PaymentGatewayData("TESTSERVERPATH")
    #end
    ;
    #if cpp
    private static var jvalue_TIMEOUT : PaymentGatewayData;
    private static function get_TIMEOUT() : PaymentGatewayData { ensureJavaStaticFields(); return jvalue_TIMEOUT; }
    public static var TIMEOUT(get, never) : PaymentGatewayData
    #else
    public static final TIMEOUT : PaymentGatewayData = new PaymentGatewayData("TIMEOUT")
    #end
    ;
    #if cpp
    private static var jvalue_PROXYPROTOCOL : PaymentGatewayData;
    private static function get_PROXYPROTOCOL() : PaymentGatewayData { ensureJavaStaticFields(); return jvalue_PROXYPROTOCOL; }
    public static var PROXYPROTOCOL(get, never) : PaymentGatewayData
    #else
    public static final PROXYPROTOCOL : PaymentGatewayData = new PaymentGatewayData("PROXYPROTOCOL")
    #end
    ;
    #if cpp
    private static var jvalue_PROXYSERVER : PaymentGatewayData;
    private static function get_PROXYSERVER() : PaymentGatewayData { ensureJavaStaticFields(); return jvalue_PROXYSERVER; }
    public static var PROXYSERVER(get, never) : PaymentGatewayData
    #else
    public static final PROXYSERVER : PaymentGatewayData = new PaymentGatewayData("PROXYSERVER")
    #end
    ;
    #if cpp
    private static var jvalue_PROXYPATH : PaymentGatewayData;
    private static function get_PROXYPATH() : PaymentGatewayData { ensureJavaStaticFields(); return jvalue_PROXYPATH; }
    public static var PROXYPATH(get, never) : PaymentGatewayData
    #else
    public static final PROXYPATH : PaymentGatewayData = new PaymentGatewayData("PROXYPATH")
    #end
    ;
    #if cpp
    private static var jvalue_PROXYUSERNAME : PaymentGatewayData;
    private static function get_PROXYUSERNAME() : PaymentGatewayData { ensureJavaStaticFields(); return jvalue_PROXYUSERNAME; }
    public static var PROXYUSERNAME(get, never) : PaymentGatewayData
    #else
    public static final PROXYUSERNAME : PaymentGatewayData = new PaymentGatewayData("PROXYUSERNAME")
    #end
    ;
    #if cpp
    private static var jvalue_PROXYPASSWORD : PaymentGatewayData;
    private static function get_PROXYPASSWORD() : PaymentGatewayData { ensureJavaStaticFields(); return jvalue_PROXYPASSWORD; }
    public static var PROXYPASSWORD(get, never) : PaymentGatewayData
    #else
    public static final PROXYPASSWORD : PaymentGatewayData = new PaymentGatewayData("PROXYPASSWORD")
    #end
    ;
    #if cpp
    private static var jvalue_PROXYPORT : PaymentGatewayData;
    private static function get_PROXYPORT() : PaymentGatewayData { ensureJavaStaticFields(); return jvalue_PROXYPORT; }
    public static var PROXYPORT(get, never) : PaymentGatewayData
    #else
    public static final PROXYPORT : PaymentGatewayData = new PaymentGatewayData("PROXYPORT")
    #end
    ;
    #if cpp
    private static var jvalue_PROXYTIMEOUT : PaymentGatewayData;
    private static function get_PROXYTIMEOUT() : PaymentGatewayData { ensureJavaStaticFields(); return jvalue_PROXYTIMEOUT; }
    public static var PROXYTIMEOUT(get, never) : PaymentGatewayData
    #else
    public static final PROXYTIMEOUT : PaymentGatewayData = new PaymentGatewayData("PROXYTIMEOUT")
    #end
    ;
    #if cpp
    private static var jvalue_SPECIAL1 : PaymentGatewayData;
    private static function get_SPECIAL1() : PaymentGatewayData { ensureJavaStaticFields(); return jvalue_SPECIAL1; }
    public static var SPECIAL1(get, never) : PaymentGatewayData
    #else
    public static final SPECIAL1 : PaymentGatewayData = new PaymentGatewayData("SPECIAL1")
    #end
    ;
    #if cpp
    private static var jvalue_SPECIAL2 : PaymentGatewayData;
    private static function get_SPECIAL2() : PaymentGatewayData { ensureJavaStaticFields(); return jvalue_SPECIAL2; }
    public static var SPECIAL2(get, never) : PaymentGatewayData
    #else
    public static final SPECIAL2 : PaymentGatewayData = new PaymentGatewayData("SPECIAL2")
    #end
    ;
    #if cpp
    private static var jvalue_SPECIAL3 : PaymentGatewayData;
    private static function get_SPECIAL3() : PaymentGatewayData { ensureJavaStaticFields(); return jvalue_SPECIAL3; }
    public static var SPECIAL3(get, never) : PaymentGatewayData
    #else
    public static final SPECIAL3 : PaymentGatewayData = new PaymentGatewayData("SPECIAL3")
    #end
    ;
    #if cpp
    private static var jvalue_SPECIAL4 : PaymentGatewayData;
    private static function get_SPECIAL4() : PaymentGatewayData { ensureJavaStaticFields(); return jvalue_SPECIAL4; }
    public static var SPECIAL4(get, never) : PaymentGatewayData
    #else
    public static final SPECIAL4 : PaymentGatewayData = new PaymentGatewayData("SPECIAL4")
    #end
    ;
    #if cpp
    private static var jvalue_SPECIAL5 : PaymentGatewayData;
    private static function get_SPECIAL5() : PaymentGatewayData { ensureJavaStaticFields(); return jvalue_SPECIAL5; }
    public static var SPECIAL5(get, never) : PaymentGatewayData
    #else
    public static final SPECIAL5 : PaymentGatewayData = new PaymentGatewayData("SPECIAL5")
    #end
    ;
    #if cpp
    private static var jvalue_SPECIAL6 : PaymentGatewayData;
    private static function get_SPECIAL6() : PaymentGatewayData { ensureJavaStaticFields(); return jvalue_SPECIAL6; }
    public static var SPECIAL6(get, never) : PaymentGatewayData
    #else
    public static final SPECIAL6 : PaymentGatewayData = new PaymentGatewayData("SPECIAL6")
    #end
    ;
    #if cpp
    private static var jvalue_SPECIAL7 : PaymentGatewayData;
    private static function get_SPECIAL7() : PaymentGatewayData { ensureJavaStaticFields(); return jvalue_SPECIAL7; }
    public static var SPECIAL7(get, never) : PaymentGatewayData
    #else
    public static final SPECIAL7 : PaymentGatewayData = new PaymentGatewayData("SPECIAL7")
    #end
    ;
    #if cpp
    private static var jvalue_SPECIAL8 : PaymentGatewayData;
    private static function get_SPECIAL8() : PaymentGatewayData { ensureJavaStaticFields(); return jvalue_SPECIAL8; }
    public static var SPECIAL8(get, never) : PaymentGatewayData
    #else
    public static final SPECIAL8 : PaymentGatewayData = new PaymentGatewayData("SPECIAL8")
    #end
    ;
    #if cpp
    private static var jvalue_SPECIAL9 : PaymentGatewayData;
    private static function get_SPECIAL9() : PaymentGatewayData { ensureJavaStaticFields(); return jvalue_SPECIAL9; }
    public static var SPECIAL9(get, never) : PaymentGatewayData
    #else
    public static final SPECIAL9 : PaymentGatewayData = new PaymentGatewayData("SPECIAL9")
    #end
    ;
    public function new(value : String) {
        this.key = value;
    }

    public function toString() : String {
        return this.key;
    }

}

