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
package org.allbinary.logic.util.queue;

import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

class BasicQueue {
    public final queueVector : BasicArrayList = new BasicArrayListD();
    public function new() {
    }

    public function offer(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            return this.offer_Any(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: offer");
    }

    // throws Exception
    // synchronized
    public function offer_Any(anyType : Any) : Bool {
        this.queueVector.add(anyType);
        return true;
    }

    public function remove(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            this.remove_Any(args[0]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: remove");
    }

    // synchronized
    public function remove_Any(anyType : Any) : Void {
        this.queueVector.remove(anyType);
    }

    // synchronized
    public function removeLast() : Any {
        var anyType : Any = this.queueVector.get(this.queueVector.size() - 1);
        this.queueVector.remove(anyType);
        return anyType;
    }

}

