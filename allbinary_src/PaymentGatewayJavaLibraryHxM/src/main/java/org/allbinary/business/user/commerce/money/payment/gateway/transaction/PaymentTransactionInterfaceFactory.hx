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
package org.allbinary.business.user.commerce.money.payment.gateway.transaction;

import org.allbinary.business.user.commerce.inventory.order.OrderHistory;
import org.allbinary.business.user.commerce.money.payment.types.PaymentType;
import org.allbinary.business.user.commerce.money.payment.types.PaymentTypeUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class PaymentTransactionInterfaceFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new PaymentTransactionInterfaceFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : PaymentTransactionInterfaceFactory;
    private static function get_instance() : PaymentTransactionInterfaceFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : PaymentTransactionInterfaceFactory
    #else
    private static final instance : PaymentTransactionInterfaceFactory = new PaymentTransactionInterfaceFactory()
    #end
    ;
    public static function getInstance() : PaymentTransactionInterfaceFactory {
        return PaymentTransactionInterfaceFactory.instance;
    }

    public function new() {
    }

    // throws Exception
    public function getInstanceFor(orderReview : OrderHistory) : PaymentTransactionInterface {
        try {
            var gatewayName : String = orderReview.getPaymentMethod();
            if (gatewayName != null) {
                var paymentType : PaymentType = PaymentTypeUtil.getInstance().get(gatewayName);
                var paymentTransactionInterfaceFactoryInterface : PaymentTransactionInterfaceFactoryInterface = paymentType.getPaymentTransactionInterfaceFactoryInterface();
                var paymentTransactionInterface : PaymentTransactionInterface = paymentTransactionInterfaceFactoryInterface.getInstanceFor(orderReview);
                return paymentTransactionInterface;
            }
            throw new jre.lang.JavaException("Failed to create PaymentTransactionInterface: " + "GatewayName is: " + gatewayName);
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PAYMENTERROR)) {
                final commonStrings : CommonStrings = CommonStrings.getInstance();
                this.logUtil.put("Failed to generate test data", this, commonStrings.GET_INSTANCE, e);
            }
            throw e;
        }
    }

}

