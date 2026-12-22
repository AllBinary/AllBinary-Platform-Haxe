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
package org.allbinary;

import javax.microedition.lcdui.Displayable;
import javax.microedition.lcdui.Form;
import javax.microedition.rms.InvalidRecordIDException;
import javax.microedition.rms.RecordStore;
import javax.microedition.rms.RecordStoreException;
import javax.microedition.rms.RecordStoreNotOpenException;
import org.allbinary.logic.NullUtil;

//Android
#if cpp
@:cppFileCode('#include <mutex>')
#end
class TsUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new TsUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : TsUtil;
    private static function get_instance() : TsUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : TsUtil
    #else
    private static final instance : TsUtil = new TsUtil()
    #end
    ;
    public static function getInstance() : TsUtil {
        return TsUtil.instance;
    }

    public function longBitsToDouble(bits : haxe.Int64) : Float {
        return jre.lang.Double.longBitsToDouble(bits);
    }

    public function intBitsToFloat(bits : Int) : Float {
        return jre.lang.Float.intBitsToFloat(bits);
    }

    public function hashCode(anyType : Any) : Int {
        return jre.lang.JavaObject.hashCode(anyType);
    }

    // throws InterruptedException
    public function waitFor(any : Any, timeoutMillis : haxe.Int64) : Void {
        final anyType : Any = (cast any : Any);
        jre.lang.JavaObject.wait(anyType, timeoutMillis);
    }

    // throws RecordStoreNotOpenException, InvalidRecordIDException, RecordStoreException
    public function getRecord(anyType : Any, recordId : Int) : haxe.ds.Vector<Int> {
        final recordStore : RecordStore = (cast anyType : RecordStore);
        var data : haxe.ds.Vector<Int> = null;
        {
        #if (cpp && allbinary_swt)
        var jmonitorN66337 = jre.lang.JavaMonitor.enter(this);
        untyped __cpp__('struct JScopeN66337 { ::jre::lang::JavaMonitor lock; ~JScopeN66337() { lock->leave(); } } jscopeN66337{ {0} }', jmonitorN66337);
        #end
            data = haxe.ds.Vector.fromArrayCopy([for (index in 0...recordStore.getRecordSize(recordId)) 0]);
            recordStore.getRecord(recordId, data, 0);
        }
        return (data.length < 1 ? NullUtil.getInstance().NULL_BYTE_ARRAY : data);
    }

    public function compareTo(a : String, b : String) : Int {
        return Reflect.compare(a, b);
    }

    public function equalIgnoreCase(a : String, b : String) : Bool {
        return (a.toLowerCase() == b.toLowerCase());
    }

    public function equalsNotstring(anyType : Any, object2 : Any) : Bool {
        return jre.lang.JavaObject.equals(anyType, object2);
    }

    public function getClassClassLoader(anyType : Any) : ClassLoader {
        return jre.lang.ClassLoader.getSystemClassLoader();
    }

    public function toNumberFromChar(value : Int) : Int {
        return value;
    }

    public function toNumber(value : Int) : Int {
        return value;
    }

    public function getByteArray(string : String) : haxe.ds.Vector<Int> {
        return jre.lang.JavaString.getBytes(string);
    }

    public function isItemListener(owner : Displayable) : Bool {
        if (Std.isOfType(owner, Form)) {
            return true;
        } else {
            return false;
        }
    }

    public function gc() : Void {
        null;
    }

    public function new() {
    }
}

