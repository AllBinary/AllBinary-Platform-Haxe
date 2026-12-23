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
package org.allbinary.business.time.created;

import org.allbinary.business.time.Time;

class TimeCreated extends Time {
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(TimeCreated);
        if (args.length == 1 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "String" : (args[0] == null || Std.isOfType(args[0], String)))) {
            final time : String = args[0];
            super(haxe.Int64.parseString(time));
            this._newTimeCreated0(time);
        }
        else if (args.length == 1) {
            final time : haxe.Int64 = args[0];
            super(time);
            this._newTimeCreated1(time);
        }
    }

    private function _newTimeCreated0(time : String) : Void {
    }

    private function _newTimeCreated1(time : haxe.Int64) : Void {
    }

}

