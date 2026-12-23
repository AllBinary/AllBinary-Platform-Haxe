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
package org.allbinary.business.time.modified;

import org.allbinary.business.time.Time;

class TimeLastModified extends Time {
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(TimeLastModified);
        if (args.length == 1 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "String" : (args[0] == null || Std.isOfType(args[0], String)))) {
            final time : String = args[0];
            super(haxe.Int64.parseString(time));
            this._newTimeLastModified0(time);
        }
        else if (args.length == 1) {
            final time : haxe.Int64 = args[0];
            super(time);
            this._newTimeLastModified1(time);
        }
    }

    private function _newTimeLastModified0(time : String) : Void {
    }

    private function _newTimeLastModified1(time : haxe.Int64) : Void {
    }

}

