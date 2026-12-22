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
package org.allbinary.business.user.commerce.money.payment.gateway.processor;

import org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterface;
import org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterfaceRequestFactory;
import org.allbinary.business.user.commerce.money.payment.types.PaymentType;
import org.allbinary.business.user.commerce.money.payment.types.PaymentTypeUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringValidationUtil;
import org.allbinary.logic.visual.transform.info.TransformInfoInterface;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class PaymentProcessorInterfaceFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new PaymentProcessorInterfaceFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : PaymentProcessorInterfaceFactory;
    private static function get_instance() : PaymentProcessorInterfaceFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : PaymentProcessorInterfaceFactory
    #else
    private static final instance : PaymentProcessorInterfaceFactory = new PaymentProcessorInterfaceFactory()
    #end
    ;
    public static function getInstance() : PaymentProcessorInterfaceFactory {
        return PaymentProcessorInterfaceFactory.instance;
    }

    public function new() {
    }

    // throws Exception
    // synchronized
    public function getInstanceFor(transformInfoInterface : TransformInfoInterface) : PaymentProcessorInterface {
        try {
            var paymentTransactionInterface : PaymentTransactionInterface = PaymentTransactionInterfaceRequestFactory.getInstance().getInstanceFor(transformInfoInterface);
            var gatewayName : String = paymentTransactionInterface.getOrderHistory().getPaymentMethod();
            if (!StringValidationUtil.getInstance().isEmpty(gatewayName)) {
                var paymentType : PaymentType = PaymentTypeUtil.getInstance().get(gatewayName);
                var paymentProcessorInterfaceFactoryInterface : PaymentProcessorInterfaceFactoryInterface = paymentType.getPaymentProcessorInterfaceFactoryInterface();
                return (cast paymentProcessorInterfaceFactoryInterface.getInstanceFor(transformInfoInterface, paymentTransactionInterface) : PaymentProcessorInterface);
            }
            throw new jre.lang.JavaException("Error Getting PaymentProcessorInterface");
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PAYMENTERROR)) {
                final commonStrings : CommonStrings = CommonStrings.getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            throw e;
        }
    }

}

