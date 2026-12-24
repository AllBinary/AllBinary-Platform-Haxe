// Generated Code Do Not Modify
package org.allbinary.time;

import jre.util.Calendar;
import org.junit.jupiter.api.Assertions;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

@:allow(org.allbinary.time) class TimeTypeTest {
    private static function millisForHourLocal(hour : Int) : haxe.Int64 {
        var cal : Calendar = Calendar.getInstance();
        cal.set(Calendar.HOUR_OF_DAY, hour);
        cal.set(Calendar.MINUTE, 0);
        cal.set(Calendar.SECOND, 0);
        cal.set(Calendar.MILLISECOND, 0);
        return cal.getTimeInMillis();
    }

    public function isNight_returnsTrue_for_hours_less_than_6() : Void {
        for (jforeachN66160 in jre.lang.JavaIterable.of(haxe.ds.Vector.fromArrayCopy(([0, 1, 2, 3, 4, 5] : Array<Int>)))) {
            var h : Int = jforeachN66160;
            var util : TimeTypeUtil = new TimeTypeTest_TestableTimeTypeUtil(h);
            Assertions.assertTrue(util.isNight(), "Expected night for hour=" + h);
        }
    }

    public function isNight_returnsTrue_for_hours_greater_than_18() : Void {
        for (jforeachN66382 in jre.lang.JavaIterable.of(haxe.ds.Vector.fromArrayCopy(([19, 20, 21, 22, 23] : Array<Int>)))) {
            var h : Int = jforeachN66382;
            var util : TimeTypeUtil = new TimeTypeTest_TestableTimeTypeUtil(h);
            Assertions.assertTrue(util.isNight(), "Expected night for hour=" + h);
        }
    }

    public function isNight_returnsFalse_for_boundary_hours_6_and_18() : Void {
        for (jforeachN66600 in jre.lang.JavaIterable.of(haxe.ds.Vector.fromArrayCopy(([6, 18] : Array<Int>)))) {
            var h : Int = jforeachN66600;
            var util : TimeTypeUtil = new TimeTypeTest_TestableTimeTypeUtil(h);
            Assertions.assertFalse(util.isNight(), "Expected day for boundary hour=" + h);
        }
    }

    public function getNightOrDay_returns_expected_label() : Void {
        var nightUtil : TimeTypeUtil = new TimeTypeTest_TestableTimeTypeUtil(0);
        Assertions.assertEquals(nightUtil.NIGHT, nightUtil.getNightOrDay());
        var dayUtil : TimeTypeUtil = new TimeTypeTest_TestableTimeTypeUtil(12);
        Assertions.assertEquals(dayUtil.DAY, dayUtil.getNightOrDay());
    }

    public function getHourOfDay_long_converts_epoch_to_local_hour() : Void {
        var util : TimeTypeUtil = new TimeTypeUtil();
        for (jforeachN67088 in jre.lang.JavaIterable.of(haxe.ds.Vector.fromArrayCopy(([0, 6, 12, 18, 23] : Array<Int>)))) {
            var h : Int = jforeachN67088;
            var millis : haxe.Int64 = TimeTypeTest.millisForHourLocal(h);
            Assertions.assertEquals(h, util.getHourOfDay_long(millis), "Hour mismatch for h=" + h);
        }
    }

    public function isNight_long_expected_ranges() : Void {
        var util : TimeTypeUtil = new TimeTypeUtil();
        for (jforeachN67364 in jre.lang.JavaIterable.of(haxe.ds.Vector.fromArrayCopy(([0, 1, 2, 3, 4, 5, 19, 20, 21, 22, 23] : Array<Int>)))) {
            var h : Int = jforeachN67364;
            var millis : haxe.Int64 = TimeTypeTest.millisForHourLocal(h);
            Assertions.assertTrue(util.isNight_long(millis), "Expected night for hour=" + h);
        }
        for (jforeachN67580 in jre.lang.JavaIterable.of(haxe.ds.Vector.fromArrayCopy(([6, 7, 12, 18] : Array<Int>)))) {
            var h : Int = jforeachN67580;
            var millis : haxe.Int64 = TimeTypeTest.millisForHourLocal(h);
            Assertions.assertFalse(util.isNight_long(millis), "Expected day for hour=" + h);
        }
    }

    public function getNightOrDay_long_consistency() : Void {
        var util : TimeTypeUtil = new TimeTypeUtil();
        var nightMillis : haxe.Int64 = TimeTypeTest.millisForHourLocal(0);
        var dayMillis : haxe.Int64 = TimeTypeTest.millisForHourLocal(12);
        Assertions.assertEquals(util.NIGHT, util.getNightOrDay_long(nightMillis));
        Assertions.assertEquals(util.DAY, util.getNightOrDay_long(dayMillis));
    }

    public function boundaries_day_for_long_based_api() : Void {
        var util : TimeTypeUtil = new TimeTypeUtil();
        for (jforeachN68152 in jre.lang.JavaIterable.of(haxe.ds.Vector.fromArrayCopy(([6, 18] : Array<Int>)))) {
            var h : Int = jforeachN68152;
            var millis : haxe.Int64 = TimeTypeTest.millisForHourLocal(h);
            Assertions.assertFalse(util.isNight_long(millis));
            Assertions.assertEquals(util.DAY, util.getNightOrDay_long(millis));
        }
    }

    public function constants_accessible_and_stable() : Void {
        var util : TimeTypeUtil = new TimeTypeUtil();
        Assertions.assertEquals("Night", util.NIGHT);
        Assertions.assertEquals("Day", util.DAY);
    }

    public function getInstance_returns_same_singleton() : Void {
        var a : TimeTypeUtil = TimeTypeUtil.getInstance();
        var b : TimeTypeUtil = TimeTypeUtil.getInstance();
        Assertions.assertSame(a, b);
    }

    public function new() {
    }
}

