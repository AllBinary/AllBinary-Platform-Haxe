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
package org.allbinary.business.time;


class Time {
    private var timeLong : Null<haxe.Int64>;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(Time);
        if (args.length == 1 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "String" : (args[0] == null || Std.isOfType(args[0], String)))) {
            final time : String = args[0];
            this._newTime0(time);
        }
        else if (args.length == 1) {
            final time : haxe.Int64 = args[0];
            this._newTime1(time);
        }
    }

    private function _newTime0(time : String) : Void {
        this.timeLong = time;
    }

    private function _newTime1(time : haxe.Int64) : Void {
        this.timeLong = time;
    }

    public function getLong() : Null<haxe.Int64> {
        return this.timeLong;
    }

    public function getlong() : haxe.Int64 {
        return jre.lang.JavaNumber.toInt64(this.timeLong);
    }

    public function toString() : String {
        return Std.string(this.getLong());
    }

}

