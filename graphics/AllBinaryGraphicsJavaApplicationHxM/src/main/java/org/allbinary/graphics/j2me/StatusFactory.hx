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
package org.allbinary.graphics.j2me;

import org.allbinary.logic.communication.log.LogUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class StatusFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new StatusFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : StatusFactory;
    private static function get_instance() : StatusFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : StatusFactory
    #else
    private static final instance : StatusFactory = new StatusFactory()
    #end
    ;
    public static function getInstance() : StatusFactory {
        return StatusFactory.instance;
    }

    private final SETSTATUS : String = "setStatus";
    private final STATUS_LABEL : String = "Status: ";
    public function setStatusNoLog(status : String) : Void {
        MyFrame.statusJLabel.setText(status);
    }

    public function setStatus(status : String) : Void {
        this.setStatusNoLog(status);
        this.logUtil.putF(this.STATUS_LABEL + status, this, this.SETSTATUS);
    }

    public function new() {
    }
}

