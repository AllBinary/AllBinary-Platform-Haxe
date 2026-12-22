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
package org.allbinary.android.input.api1;

import org.allbinary.android.input.VirtualKeyboard;
import org.allbinary.input.event.VirtualKeyboardEventListenerInterface;
import android.app.Activity;
import org.allbinary.input.event.VirtualKeyboardEvent;
import org.allbinary.logic.util.event.AllBinaryEventObject;

class VirtualKeyboardAPI1 extends VirtualKeyboard implements VirtualKeyboardEventListenerInterface {
    public static var MIN_API : Int = 1;
    public static var MAX_API : Int = 2;
    public function new(activity : Activity) {
        super();
    }

    public override function onVirtualKeyboardEvent(virtualKeyboardEvent : VirtualKeyboardEvent) : Void {
        super.onVirtualKeyboardEvent(virtualKeyboardEvent);
    }

    public override function onEvent(eventObject : AllBinaryEventObject) : Void {
        super.onEvent(eventObject);
    }

}

