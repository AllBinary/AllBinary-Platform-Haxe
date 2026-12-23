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
//import javax.servlet.http.HttpServletRequest;
import org.allbinary.business.user.commerce.money.payment.types.BasicPaymentType;
import org.allbinary.business.user.commerce.money.payment.types.BasicPaymentTypeUtil;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.http.request.RequestParams;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class PaymentGatewayInterfaceFactory implements PaymentGatewayInterfaceFactoryInterface {
    public final logUtil : LogUtil = LogUtil.getInstance();
    public function new() {
    }

    public function getInstanceFor(...args : Dynamic) : Dynamic {
        if (args.length == 1 && (args[0] == null || Std.isOfType(args[0], HttpServletRequest))) {
            return this.getInstanceFor_HttpServletRequest(args[0]);
        }
        if (args.length == 1 && (args[0] == null || Std.isOfType(args[0], BasicPaymentType))) {
            return this.getInstanceFor_BasicPaymentType(args[0]);
        }
        if (args.length == 1) {
            return this.getInstanceFor_HashMap(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: getInstance");
    }

    // throws Exception
    public function getInstanceFor_HttpServletRequest(httpServletRequest : HttpServletRequest) : PaymentGatewayInterface {
        final commonStrings : CommonStrings = CommonStrings.getInstance();
        try {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PAYMENT)) {
                this.logUtil.putF("Getting", this, commonStrings.GET_INSTANCE);
            }
            return this.getInstanceFor(new RequestParams(httpServletRequest).toHashMap());
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PAYMENTERROR)) {
                this.logUtil.put(commonStrings.EXCEPTION, this, "getInstance(HttpServletRequest)", e);
            }
            throw e;
        }
    }

    // throws Exception
    public function getInstanceFor_BasicPaymentType(paymentType : BasicPaymentType) : PaymentGatewayInterface {
        var hashMap : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
        hashMap.put(Std.string(PaymentGatewayData.NAME), paymentType.getName());
        return this.getInstanceFor(hashMap);
    }

    // throws Exception
    public function getInstanceFor_HashMap(hashMap : HashMap<Dynamic, Dynamic>) : PaymentGatewayInterface {
        final commonStrings : CommonStrings = CommonStrings.getInstance();
        try {
            var gatewayName : String = (cast hashMap.get(Std.string(PaymentGatewayData.NAME)) : String);
            var paymentType : BasicPaymentType = BasicPaymentTypeUtil.getInstance().get(gatewayName);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PAYMENT)) {
                this.logUtil.putF("Getting PaymentGatewayInterface for PaymentType: " + paymentType.getName() + " with: " + hashMap, this, commonStrings.GET_INSTANCE);
            }
            var paymentGatewayInterfaceFactoryInterface : PaymentGatewayInterfaceFactoryInterface = paymentType.getPaymentGatewayInterfaceFactoryInterface();
            return paymentGatewayInterfaceFactoryInterface.getInstanceFor(hashMap);
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PAYMENTERROR)) {
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            throw e;
        }
    }

}

