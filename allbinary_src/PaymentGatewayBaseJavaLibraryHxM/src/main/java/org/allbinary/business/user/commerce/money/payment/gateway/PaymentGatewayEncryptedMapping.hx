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
package org.allbinary.business.user.commerce.money.payment.gateway;

import jre.util.HashMap;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.data.tables.TableMappingInterface;

class PaymentGatewayEncryptedMapping implements TableMappingInterface {
    private var paymentGatewayInterface : PaymentGatewayInterface;
    public function new(paymentGatewayInterface : PaymentGatewayInterface) {
        this.paymentGatewayInterface = paymentGatewayInterface;
    }

    public function toHashMap(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.toHashMap_();
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: toHashMap");
    }

    // throws Exception
    public function toHashMap_() : HashMap<Dynamic, Dynamic> {
        return this.paymentGatewayInterface.toHashMap(true);
    }

    public function toVector(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.toVector_();
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: toVector");
    }

    public function toVector_() : BasicArrayList {
        return this.paymentGatewayInterface.toVector(true);
    }

    // throws Exception
    public function getKey() : Any {
        return (cast this.paymentGatewayInterface.getKey() : Any);
    }

}

