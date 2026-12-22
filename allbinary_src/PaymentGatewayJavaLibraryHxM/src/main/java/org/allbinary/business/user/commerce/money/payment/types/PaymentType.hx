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
package org.allbinary.business.user.commerce.money.payment.types;

import jre.util.HashMap;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData;
import org.allbinary.business.user.commerce.money.payment.gateway.processor.PaymentProcessorInterfaceFactoryInterface;
import org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterfaceFactoryInterface;
import org.allbinary.logic.StdUtil;

class PaymentType {
    private var basicPaymentType : BasicPaymentType;
    private var paymentTransactionInterfaceFactoryInterface : PaymentTransactionInterfaceFactoryInterface;
    private var paymentProcessorInterfaceFactoryInterface : PaymentProcessorInterfaceFactoryInterface;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(PaymentType);
        if (args.length == 1) {
            final basicPaymentType : BasicPaymentType = args[0];
            this._newPaymentType0(basicPaymentType);
        }
        else if (args.length == 3) {
            final basicPaymentType : BasicPaymentType = args[0];
            final paymentTransactionInterfaceFactoryInterface : PaymentTransactionInterfaceFactoryInterface = args[1];
            final paymentProcessorInterfaceFactoryInterface : PaymentProcessorInterfaceFactoryInterface = args[2];
            this._newPaymentType1(basicPaymentType, paymentTransactionInterfaceFactoryInterface, paymentProcessorInterfaceFactoryInterface);
        }
    }

    private function _newPaymentType0(basicPaymentType : BasicPaymentType) : Void {
        this.basicPaymentType = basicPaymentType;
        this.paymentTransactionInterfaceFactoryInterface = null;
        this.paymentProcessorInterfaceFactoryInterface = null;
        PaymentTypeUtil.getInstance().add(this);
    }

    private function _newPaymentType1(basicPaymentType : BasicPaymentType, paymentTransactionInterfaceFactoryInterface : PaymentTransactionInterfaceFactoryInterface, paymentProcessorInterfaceFactoryInterface : PaymentProcessorInterfaceFactoryInterface) : Void {
        this.basicPaymentType = basicPaymentType;
        this.paymentTransactionInterfaceFactoryInterface = paymentTransactionInterfaceFactoryInterface;
        this.paymentProcessorInterfaceFactoryInterface = paymentProcessorInterfaceFactoryInterface;
        PaymentTypeUtil.getInstance().add(this);
    }

    // throws Exception
    public function getPaymentTransactionInterfaceFactoryInterface() : PaymentTransactionInterfaceFactoryInterface {
        if (this.paymentTransactionInterfaceFactoryInterface == null) {
            throw new jre.lang.JavaException("PaymentTransactionInterfaceFactoryInterface is Null");
        }
        return this.paymentTransactionInterfaceFactoryInterface;
    }

    // throws Exception
    public function getPaymentProcessorInterfaceFactoryInterface() : PaymentProcessorInterfaceFactoryInterface {
        if (this.paymentProcessorInterfaceFactoryInterface == null) {
            throw new jre.lang.JavaException("PaymentProcessorInterfaceFactoryInterface is Null");
        }
        return this.paymentProcessorInterfaceFactoryInterface;
    }

    public function toVector() : BasicArrayList {
        var vector : BasicArrayList = new BasicArrayListD();
        vector.addAllList(this.getBasicPaymentType().toVector());
        if (this.paymentTransactionInterfaceFactoryInterface != null) {
            vector.add(std.Type.getClassName(std.Type.getClass(this.paymentTransactionInterfaceFactoryInterface)));
        }
        if (this.paymentProcessorInterfaceFactoryInterface != null) {
            vector.add(std.Type.getClassName(std.Type.getClass(this.paymentProcessorInterfaceFactoryInterface)));
        }
        return vector;
    }

    public function toHashMap() : HashMap<Dynamic, Dynamic> {
        var hashMap : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
        hashMap.putAll(this.getBasicPaymentType().toHashMap());
        if (this.paymentTransactionInterfaceFactoryInterface != null) {
            hashMap.put(Std.string(PaymentGatewayData.PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE), std.Type.getClassName(std.Type.getClass(this.paymentTransactionInterfaceFactoryInterface)));
        }
        if (this.paymentProcessorInterfaceFactoryInterface != null) {
            hashMap.put(Std.string(PaymentGatewayData.PAYMENTPROCESSORINTERFACEFACTORYINTERFACE), std.Type.getClassName(std.Type.getClass(this.paymentProcessorInterfaceFactoryInterface)));
        }
        return hashMap;
    }

    public function getBasicPaymentType() : BasicPaymentType {
        return this.basicPaymentType;
    }

}

