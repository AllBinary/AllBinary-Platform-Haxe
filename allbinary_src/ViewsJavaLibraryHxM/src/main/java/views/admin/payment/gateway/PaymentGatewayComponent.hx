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
package views.admin.payment.gateway;

import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterface;
import org.allbinary.business.user.commerce.money.payment.gateway.modules.gateway.PaymentGatewayDomNodeFactoryInterface;
import org.allbinary.business.user.commerce.money.payment.types.BasicPaymentType;
import org.allbinary.business.user.commerce.money.payment.types.BasicPaymentTypeUtil;
import org.allbinary.data.tree.dom.DomNodeInterface;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.visual.transform.info.TransformInfoInterface;
import views.business.context.modules.storefront.HttpStoreComponentView;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class PaymentGatewayComponent extends HttpStoreComponentView {
    public final logUtil_PaymentGatewayComponent : LogUtil;
    private var paymentGatewayInterface : PaymentGatewayInterface;
    public function new(transformInfoInterface : TransformInfoInterface, paymentGatewayInterface : PaymentGatewayInterface) {
        super(transformInfoInterface);
        this.logUtil_PaymentGatewayComponent = LogUtil.getInstance();
        this.paymentGatewayInterface = paymentGatewayInterface;
    }

    // throws Exception
    public function addDomNodeInterfaces() : Void {
        var paymentType : BasicPaymentType = BasicPaymentTypeUtil.getInstance().get(this.paymentGatewayInterface.getName());
        var paymentGatewayDomNodeFactoryInterface : PaymentGatewayDomNodeFactoryInterface = paymentType.getPaymentGatewayDomNodeFactoryInterface();
        var domNodeInterface : DomNodeInterface = (cast paymentGatewayDomNodeFactoryInterface.getInstanceFor(this.paymentGatewayInterface) : DomNodeInterface);
        this.addDomNodeInterface(domNodeInterface);
    }

    public override function view_() : String {
        try {
            this.addDomNodeInterfaces();
            return super.view_();
        } catch (e : haxe.Exception) {
            var error : String = "Failed to view payment gateway";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR)) {
                this.logUtil_PaymentGatewayComponent.put(this.commonStrings.EXCEPTION, this, "view()", e);
            }
            return error;
        }
    }

}

