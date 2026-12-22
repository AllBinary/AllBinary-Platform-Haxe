// Generated Code Do Not Modify
package org.allbinary.time;

import jre.util.Calendar;
import org.junit.jupiter.api.Assertions;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

@:allow(org.allbinary.time) class TimeTypeTest_TestableTimeTypeUtil extends TimeTypeUtil {
    private final hour : Int;
    public function new(hour : Int) {
        super();
        this.hour = hour;
    }

    public override function getHourOfDay_() : Int {
        return this.hour;
    }

}

