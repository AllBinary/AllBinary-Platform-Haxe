/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
package org.allbinary.game.layer.capital.event;

import org.allbinary.game.identification.Group;

class CapitalEventHandlerFactory {
    private static final capitalEventHandlerArray : haxe.ds.Vector<CapitalEventHandler> = haxe.ds.Vector.fromArrayCopy([for (index in 0...10) null]);
    #if cpp
    @:keep private static final jstaticBlock0 : Bool = runJstaticBlock0();
    private static function runJstaticBlock0() : Bool {
        {
            var index : Int = CapitalEventHandlerFactory.capitalEventHandlerArray.length - 1;
            while (index >= 0) {
            CapitalEventHandlerFactory.capitalEventHandlerArray[index] = new CapitalEventHandler();
                index--;
            }
        }
        return true;
    }
    #else
    static function __init__() {
        {
            var index : Int = CapitalEventHandlerFactory.capitalEventHandlerArray.length - 1;
            while (index >= 0) {
            CapitalEventHandlerFactory.capitalEventHandlerArray[index] = new CapitalEventHandler();
                index--;
            }
        }
    }
    #end
    public static function getInstance(groupInterface : Group) : CapitalEventHandler {
        final groupId : Int = jre.lang.JavaNumber.toInt(groupInterface.getGroupId());
        return CapitalEventHandlerFactory.capitalEventHandlerArray[groupId];
    }

    public static function removeAll() : Void {
        {
            var index : Int = CapitalEventHandlerFactory.capitalEventHandlerArray.length - 1;
            while (index >= 0) {
            CapitalEventHandlerFactory.capitalEventHandlerArray[index].removeAllListeners();
                index--;
            }
        }
    }

    public function new() {
    }
}

