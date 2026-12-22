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
package org.allbinary.logic.system.hardware.components.linux;

import org.allbinary.logic.system.hardware.components.interfaces.HardDriveControllerInterface;
import org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface;

class HardDriveController implements HardwareComponentInterface implements HardDriveControllerInterface {
    private var data : String;
    public function new(data : String) {
        this.data = data;
    }

    public function compareTo(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            return this.compareTo_HardwareComponentInterface(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: compareTo");
    }

    public function compareTo_HardwareComponentInterface(componentInterface : HardwareComponentInterface) : Bool {
        return true;
    }

    public function toString() : String {
        return this.data;
    }

}

