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
package org.apache.xmlrpc;

import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class NullXmlRpcHandler implements XmlRpcHandler {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_XML_RPC_HANDLER = new NullXmlRpcHandler();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_XML_RPC_HANDLER : NullXmlRpcHandler;
    private static function get_NULL_XML_RPC_HANDLER() : NullXmlRpcHandler { ensureJavaStaticFields(); return jvalue_NULL_XML_RPC_HANDLER; }
    public static var NULL_XML_RPC_HANDLER(get, never) : NullXmlRpcHandler
    #else
    public static final NULL_XML_RPC_HANDLER : NullXmlRpcHandler = new NullXmlRpcHandler()
    #end
    ;
    // throws Exception
    public function execute(method : String, params : BasicArrayList) : Any {
        return NullUtil.getInstance().NULL_OBJECT;
    }

    public function new() {
    }
}

