// Generated Code Do Not Modify
package org.allbinary.time;

import jre.util.Calendar;
import jre.util.TimeZone;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class TimeTypeUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new TimeTypeUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : TimeTypeUtil;
    private static function get_instance() : TimeTypeUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : TimeTypeUtil
    #else
    private static final instance : TimeTypeUtil = new TimeTypeUtil()
    #end
    ;
    public static function getInstance() : TimeTypeUtil {
        return TimeTypeUtil.instance;
    }

    public final NIGHT : String = "Night";
    public final DAY : String = "Day";
    public function isNight(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.isNight_();
        }
        if (args.length == 1) {
            return this.isNight_long(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: isNight");
    }

    public function isNight_() : Bool {
        final hoursOfDay : Int = this.getHourOfDay();
        return hoursOfDay < 6 || hoursOfDay > 18;
    }

    public function getHourOfDay(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.getHourOfDay_();
        }
        if (args.length == 1) {
            return this.getHourOfDay_long(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: getHourOfDay");
    }

    public function getHourOfDay_() : Int {
        final calendar : Calendar = Calendar.getInstance();
        return calendar.get(Calendar.HOUR_OF_DAY);
    }

    public function getNightOrDay(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.getNightOrDay_();
        }
        if (args.length == 1) {
            return this.getNightOrDay_long(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: getNightOrDay");
    }

    public function getNightOrDay_() : String {
        return (this.isNight() ? this.NIGHT : this.DAY);
    }

    public function getHourOfDay_long(timeInMillis : haxe.Int64) : Int {
        final calendar : Calendar = Calendar.getInstance();
        calendar.setTimeInMillis(timeInMillis);
        return calendar.get(Calendar.HOUR_OF_DAY);
    }

    public function isNight_long(timeInMillis : haxe.Int64) : Bool {
        final hoursOfDay : Int = this.getHourOfDay_long(timeInMillis);
        return hoursOfDay < 6 || hoursOfDay > 18;
    }

    public function getNightOrDay_long(timeInMillis : haxe.Int64) : String {
        return (this.isNight_long(timeInMillis) ? this.NIGHT : this.DAY);
    }

    public function new() {
    }
}

