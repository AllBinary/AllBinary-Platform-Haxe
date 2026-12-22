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
package org.allbinary.content;

import org.allbinary.android.NullParcelable;
import javax.microedition.lcdui.Command;
import android.app.PendingIntent;
import android.content.Context;
import android.os.Parcelable;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class NotificationBuilder {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_NOTIFICATION_BUILDER = new NotificationBuilder();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_NOTIFICATION_BUILDER : NotificationBuilder;
    private static function get_NULL_NOTIFICATION_BUILDER() : NotificationBuilder { ensureJavaStaticFields(); return jvalue_NULL_NOTIFICATION_BUILDER; }
    public static var NULL_NOTIFICATION_BUILDER(get, never) : NotificationBuilder
    #else
    public static final NULL_NOTIFICATION_BUILDER : NotificationBuilder = new NotificationBuilder()
    #end
    ;
    public function build(context : Context, command : Command, message : String, integer : Null<Int>, pendingIntent : PendingIntent) : Parcelable {
        return NullParcelable.NULL_PARCELABLE;
    }

    public function new() {
    }
}

