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
package org.allbinary.android;

import android.os.Parcelable;
import android.os.Parcel;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class NullParcelable implements Parcelable {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_PARCELABLE = new NullParcelable();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_PARCELABLE : NullParcelable;
    private static function get_NULL_PARCELABLE() : NullParcelable { ensureJavaStaticFields(); return jvalue_NULL_PARCELABLE; }
    public static var NULL_PARCELABLE(get, never) : NullParcelable
    #else
    public static final NULL_PARCELABLE : NullParcelable = new NullParcelable()
    #end
    ;
    public function describeContents() : Int {
        throw new jre.lang.JavaException();
    }

    public function writeToParcel(dest : Parcel, flags : Int) : Void {
    }

    public function new() {
    }
}

